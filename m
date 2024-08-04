From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] qemu: add user space emulator only variant
Date: Sun, 04 Aug 2024 11:11:08 +0000
Message-ID: <314998.rc1703153114@nixpkgs.nixlore.dev>
In-Reply-To: <314998.rc1701944214@nixpkgs.nixlore.dev>
References: <314998@nixpkgs.nixlore.dev> <314998.rc1701944214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314998#discussion_r1703153114
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -5,45 +5,53 @@
> [...]
> -                    else null)
> +                    else if userOnly
> +                    then map (system: (lib.systems.elaborate { inherit system; }).qemuArch + "-linux-user") [
> +                      "aarch64-linux" "armv7l-linux"
> +                      "i386-linux" "x86_64-linux"
> +                      "powerpc-linux" "powerpc64-linux" "powerpc64le-linux"
> +                      "riscv32-linux" "riscv64-linux"
> +                    ] else null)

Sorry, I should have explained this better. I [already default-disabled](https://github.com/NixOS/nixpkgs/blob/5c4287c400723c89bbe6b15f0b29e3a7cb7a31ac/pkgs/applications/virtualization/qemu/default.nix#L201-L203) hexagon on static tools only. If I don't do that, the build fails for both `.#legacyPackages.{x86_64,aarch64}-linux.pkgsStatic.qemu-user` with the following log:

```
Program flex found: YES (/nix/store/z1fkfc5ca0rra7m5zrh8i92mx18w9i00-flex-2.6.4/bin/flex)
Program bison found: YES 3.8.2 3.8.2 (/nix/store/abm55q8k9lsbz7kv2v68ns7hkdks2v2q-bison-3.8.2/bin/bison)
Found pkg-config: YES (/nix/store/zdvrzlvzbn9ymb0z8na50w995j8np16z-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Did not find CMake 'cmake'
Found CMake: NO
Build-time dependency glib-2.0 found: NO

../target/hexagon/meson.build:191:15: ERROR: Dependency lookup for glib-2.0 with method 'pkgconfig' failed: Could not generate libs for glib-2.0:
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
```

There is a `dependency('glib-2.0', native: true)` in there. Which I thought should work since it's `native`. (rel: [`native` meson docs](https://github.com/mesonbuild/meson/blob/fa4f2339465ce3d755e2df802ebd5aa962e2ad27/docs/yaml/functions/dependency.yaml#L148-L151)). Hm.
