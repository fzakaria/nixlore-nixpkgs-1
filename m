From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steam: cannot no longer set `privateTmp = false;`
Date: Wed, 23 Oct 2024 01:49:26 +0000
Message-ID: <350598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350598
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
My steam configuration looks like:
```nix
  programs.steam = {
    enable = true;
    gamescopeSession.enable = true;
    extest.enable = true;
    package = pkgs.steam.override {
      privateTmp = false;
      extraEnv = { STEAM_FORCE_DESKTOPUI_SCALING = "1.5"; };
      extraPkgs = pkgs:
        with pkgs; [
          liberation_ttf
          wqy_zenhei
          # Gamescope
          xorg.libXcursor
          xorg.libXi
          xorg.libXinerama
          xorg.libXScrnSaver
          libpng
          libpulseaudio
          libvorbis
          stdenv.cc.cc.lib
          libkrb5
          keyutils
          gamemode
        ];
    };
    extraCompatPackages = with pkgs; [ proton-ge-bin ];
  };
```
I need to set `privateTmp = false;` so that steam can make use of gamescope correctly as of the latest unstable nixpkgs at the time of writing (1997e4aa514312c1af7e2bda7fad1644e778ff26) I can no longer set this resulting in:
```
error:
       … while calling the 'head' builtin

         at /nix/store/dyzl40h25l04565n90psbhzgnc5vp2xr-source/lib/attrsets.nix:1575:11:

         1574|         || pred here (elemAt values 1) (head values) then
         1575|           head values
             |           ^
         1576|         else

       … while evaluating the attribute 'value'

         at /nix/store/dyzl40h25l04565n90psbhzgnc5vp2xr-source/lib/modules.nix:816:9:

          815|     in warnDeprecation opt //
          816|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          817|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: function 'anonymous lambda' called with unexpected argument 'privateTmp'

       at /nix/store/dyzl40h25l04565n90psbhzgnc5vp2xr-source/pkgs/by-name/st/steam/package.nix:1:1:

            1| {
             | ^
            2|   lib,
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a steam package override
2. Set `privateTmp = false;` within the oveerride
3. Observe the above error.

### Expected behavior

A successful evaluation

### Notify maintainers

@K900
@Atemu

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.1-cachyos, NixOS, 24.11 (Vicuna), 24.11.20241001.27e30d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/lryfc8mhk1czqsa421di2y5nzz5c3b8m-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/350598
