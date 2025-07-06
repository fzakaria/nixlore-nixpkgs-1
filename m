From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui{,-beta}: Re-enable Wayland support
Date: Sun, 06 Jul 2025 19:08:35 +0000
Message-ID: <422792.c3042345166@nixpkgs.nixlore.dev>
In-Reply-To: <422792@nixpkgs.nixlore.dev>
References: <422792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422792#issuecomment-3042345166
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After fixing the build, it doesn't seem to resolve issue for me. cant copy out of 1password still on hyprland, sadly.

This is my test setup with `nixpkgs` flake input pointing to `github:nixos/nixpkgs/refs/pull/422792/head`

```
nix-repl> flake.inputs.nixpkgs.sourceInfo
{
  lastModified = 1751811877;
  lastModifiedDate = "20250706142437";
  narHash = "sha256-3zqXduUO70BFtDQe62NUOqR5LorbBaorzHlH1MTZ8cs=";
  outPath = "/nix/store/zwv9nkanibn3lxk0fb9y1p6iqahy0g5k-source";
  rev = "cea6d77f662d2b06b714c44d5df4a7eae7df9ed7";
  shortRev = "cea6d77";
}

nix-repl> config.programs._1password-gui.enable
true

nix-repl> :p config.programs._1password-gui.package.preFixup
# makeWrapper defaults to makeBinaryWrapper due to wrapGAppsHook
# but we need a shell wrapper specifically for `NIXOS_OZONE_WL`.
# Electron is trying to open udev via dlopen()
# and for some reason that doesn't seem to be impacted from the rpath.
# Adding udev to LD_LIBRARY_PATH fixes that.
# Make xdg-open overrideable at runtime.
makeShellWrapper $out/share/1password/1password $out/bin/1password \
  "${gappsWrapperArgs[@]}" \
  --suffix PATH : /nix/store/ycs78inxj1xdsc5xyv1mlfbizqqkzmni-xdg-utils-1.2.1/bin \
  --prefix LD_LIBRARY_PATH : /nix/store/2bg4m8ylkqdrsqvkxk7dgn219cpzmgzz-systemd-minimal-libs-257.6/lib \
  --add-flags "\${NIXOS_OZONE_WL:+--ozone-platform-hint=auto}"
```

With `NIXOS_OZONE_WL=1` in the session, I can observe 1password is being run with the only flag it's passed:

```
% pgrep -af 1password\ --ozone
86417 /nix/store/wcr3xjab99qddxr4m1cp83nqpw1yid49-1password-8.10.82/share/1password/1password --ozone-platform-hint=auto
```

I can visually observe if my 1P is running under Wayland by the presence of fractional scaling, but just to be sure I also check `xlsclients` to ensure it's not running under Xwayland.

To be positively sure, I _think_ you can use `nixpkgs#lswt` to list Wayland top levels. Mutter doesn't support the required protocol for lswt but looks like Hyprland does (https://wayland.app/protocols/wlr-foreign-toplevel-management-unstable-v1)

Clipboard access works for me under Gnome (Mutter).
