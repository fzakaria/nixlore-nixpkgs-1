From: "tomsrobots" <tomsrobots@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xwayland "ninja: fatal: posix_spawn: No such file or directory"
Date: Tue, 12 Nov 2024 18:11:41 +0000
Message-ID: <355482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355482
X-GitHub-Login: tomsrobots
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating to the latest flake on Unstable, I can no longer build and it looks like xwayland is the culprit. I am using Hyprland and including it in my configuration with the following:
```
{
  programs.hyprland.enable = true;
  environment.sessionVariables.NIXOS_OZONE_WL = "1";
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-hyprland ];

  environment.systemPackages = with pkgs; [
    hyprpicker
    hyprcursor
    hyprlock
    hypridle
    hyprpaper
  ];
}
```

When I build I get the following failure:
```
WARNING: Project specifies a minimum meson_version '>= 0.56.0' but uses features which were added in newer versions:
 * 0.62.0: {'pkgconfig.generate implicit variable for builtin directories'}

xwayland 24.1.4

  User defined options
    auto_features    : enabled
    bindir           : /nix/store/fidnip13ky1r8nwvs91s0i5p40wk2ylx-xwayland-24.1.4/bin
    buildtype        : plain
    includedir       : /nix/store/fidnip13ky1r8nwvs91s0i5p40wk2ylx-xwayland-24.1.4/include
    infodir          : /nix/store/fidnip13ky1r8nwvs91s0i5p40wk2ylx-xwayland-24.1.4/share/info
    libdir           : /nix/store/fidnip13ky1r8nwvs91s0i5p40wk2ylx-xwayland-24.1.4/lib
    libexecdir       : /nix/store/fidnip13ky1r8nwvs91s0i5p40wk2ylx-xwayland-24.1.4/libexec
    localedir        : /nix/store/fidnip13ky1r8nwvs91s0i5p40wk2ylx-xwayland-24.1.4/share/locale
    mandir           : /nix/store/fidnip13ky1r8nwvs91s0i5p40wk2ylx-xwayland-24.1.4/share/man
    prefix           : /nix/store/fidnip13ky1r8nwvs91s0i5p40wk2ylx-xwayland-24.1.4
    sbindir          : /nix/store/fidnip13ky1r8nwvs91s0i5p40wk2ylx-xwayland-24.1.4/sbin
    wrap_mode        : nodownload
    default_font_path: /run/current-system/sw/share/X11/fonts
    libunwind        : true
    xcsecurity       : true
    xkb_bin_dir      : /nix/store/ccf74j10l70plfqcgzyi98acqxx6nn0d-xkbcomp-1.4.7/bin
    xkb_dir          : /nix/store/x0fhf03s4yprml8a0m3yzpxsq11anar8-xkeyboard-config-2.43/etc/X11/xkb
    xkb_output_dir   : /nix/store/fidnip13ky1r8nwvs91s0i5p40wk2ylx-xwayland-24.1.4/share/X11/xkb/compiled

Found ninja-1.12.1 at /nix/store/m5d2zsm9252fdr825lahyqxpn2av8136-ninja-1.12.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16
ninja: fatal: posix_spawn: No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355482
