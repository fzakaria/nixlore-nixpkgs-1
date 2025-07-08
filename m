From: "valpackett" <valpackett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Tue, 08 Jul 2025 22:38:35 +0000
Message-ID: <413255.c3050471149@nixpkgs.nixlore.dev>
In-Reply-To: <413255@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#issuecomment-3050471149
X-GitHub-Login: valpackett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> stuck with nixGL and manually juggling LD_LIBRARY_PATHs

well, nixGL does a bunch of stuff we don't care about (nvidia, vdpau…) and like 2-5 lines that actually matter.

To make the host GLVND libGL find Mesa, all we need is either an LD_LIBRARY_PATH to the host Mesa, or a manual `/run/opengl-driver` symlink to the same. The host libGL thunk actually already has the host GLVND on its RPATH (I've used `patchelf` for other libraries though they don't all always work well). I also modified the `ThunksDB.json` to intercept actual Nix store paths to emulated libGL:

ad-hoc hacks turned into nix code that modifies the fex package from here
```nix
  let
    thunksConf = armpkgs.writeText "nixthunks.json" (builtins.toJSON { DB = {
      GL = {
        Library = "libGL-guest.so";
        Overlay = builtins.map (m: "${m.pre}/${m.name}") (armpkgs.lib.cartesianProduct {
          pre = ["${x64pkgs.libglvnd}/lib" "${i686pkgs.libglvnd}/lib" "@PREFIX_LIB@"];
          name = ["libGL.so" "libGL.so.1" "libGL.so.1.2.0" "libGL.so.1.7.0"];
        });
      };
      Vulkan = {
        Library = "libvulkan-guest.so";
        Overlay = builtins.map (m: "${m.pre}/${m.name}") (armpkgs.lib.cartesianProduct {
          pre = [
            "${x64pkgs.vulkan-loader}/lib" "${i686pkgs.vulkan-loader}/lib"
            # does not actually catch it by that path:
            "/usr/lib/pressure-vessel/overrides/lib/x86_64-linux-gnu"
            "/usr/lib/pressure-vessel/overrides/lib/i386-linux-gnu"
            "@HOME@/.local/share/Steam/ubuntu12_32/steam-runtime/usr/lib/x86_64-linux-gnu"
            "@HOME@/.local/share/Steam/ubuntu12_32/steam-runtime/usr/lib/i386-linux-gnu"
            "@PREFIX_LIB@"
          ];
          name = ["libvulkan.so" "libvulkan.so.1" "libvulkan.so.1.3.239" "libvulkan.so.${x64pkgs.lib.getVersion x64pkgs.vulkan-loader}"];
        });
      };
      drm = {
        Library = "libdrm-guest.so";
        Overlay = builtins.map (m: "${m.pre}/${m.name}") (armpkgs.lib.cartesianProduct {
          pre = ["${x64pkgs.libdrm}/lib" "@PREFIX_LIB@"];
          name = ["libdrm.so" "libdrm.so.2" "libdrm.so.2.4.0" "libdrm.so.${x64pkgs.lib.getVersion x64pkgs.libdrm}"];
        });
      };
      asound = {
        Library = "libasound-guest.so";
        Overlay = builtins.map (m: "${m.pre}/${m.name}") (armpkgs.lib.cartesianProduct {
          pre = ["${x64pkgs.alsa-lib}/lib" "@PREFIX_LIB@"];
          name = ["libasound.so" "libasound.so.2" "libasound.so.2.0.0"];
        });
      };
      WaylandClient = {
        Library = "libwayland-client-guest.so";
        Overlay = builtins.map (m: "${m.pre}/${m.name}") (armpkgs.lib.cartesianProduct {
          pre = ["${x64pkgs.wayland}/lib" "${i686pkgs.wayland}/lib" "@PREFIX_LIB@"];
          name = ["libwayland-client.so" "libwayland-client.so.0" "libwayland-client.so.0.20.0"
            "libwayland-client.so.0.${x64pkgs.lib.removePrefix "1." (x64pkgs.lib.getVersion x64pkgs.wayland)}"];
        });
      };
    }; });
    # at least with turnip, steamwebhelper using vulkan results in a lot of glitches
    # XXX: Vulkan=0 does not apply from there?? have to copy the file to ~/.config/.fex-emu/AppConfig/ ????
    steamwebConf = armpkgs.writeText "steamweb.json" (builtins.toJSON { ThunksDB = { GL = 0; Vulkan = 0; }; });
    patchedFex = armpkgs.fex.overrideAttrs (old: {
      postFixup = ''
        # GL already includes the path to host libglvnd!

        patchelf --add-rpath ${armpkgs.lib.makeLibraryPath [armpkgs.vulkan-loader]} \
          $out/lib/fex-emu/HostThunks/libvulkan-host.so \
          $out/lib/fex-emu/HostThunks_32/libvulkan-host.so

        patchelf --add-rpath ${armpkgs.lib.makeLibraryPath [armpkgs.libdrm]} \
          $out/lib/fex-emu/HostThunks/libdrm-host.so

        patchelf --add-rpath ${armpkgs.lib.makeLibraryPath [armpkgs.wayland]} \
          $out/lib/fex-emu/HostThunks/libwayland-client-host.so \
          $out/lib/fex-emu/HostThunks_32/libwayland-client-host.so

        patchelf --add-rpath ${armpkgs.lib.makeLibraryPath [armpkgs.alsa-lib]} \
          $out/lib/fex-emu/HostThunks/libasound-host.so

        cp ${thunksConf} $out/share/fex-emu/ThunksDB.json
        cp ${steamwebConf} $out/share/fex-emu/AppConfig/steamwebhelper.json
      '';
    });
  in …
```
…and I got Steam with Portal 2 (GL) working eventually! However, the one really cursed issue I've encountered is that the steamapps' shebangs are not respected, everything is forcibly launched with a Nix bash, so I've had to do awful things like adding
```
echo "$0, $SHELL, $BASH"
[ -z "$BASH_VERSION" ] && exec /bin/bash "$0" "$@"
```
to `.local/share/Steam/steamapps/common/Portal 2/portal2.sh` (the echo just to see what's going on: that's where I saw `$SHELL` being a /nix/store path, when this is supposed to be running in a container).
