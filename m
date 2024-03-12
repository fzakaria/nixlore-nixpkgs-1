From: "xrun1" <xrun1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SVP broken by mpv 0.37.0's vf-del removal
Date: Tue, 12 Mar 2024 21:37:42 +0000
Message-ID: <295429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295429
X-GitHub-Login: xrun1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When changing an SVP option during playback or the played file in mpv, starting from mpv 0.37.0, due to https://github.com/mpv-player/mpv/commit/b56e63e2a96b67aff4050d4db06ee67665893c36, it spams:
```console
Option vf-del: 0 doesn't exist.
```
and SVP no longer reports any connected player at the bottom of its window after that. 

### Steps To Reproduce
1. Run `SVPManager`
2. Click top left logo, "Open file via mpv", pick a video
3. While the video is playing, switch back and forth between one of the buttons under "Do frame rate conversion" like "To screen" and "Movie x2" 

### Expected behavior
In mpv 0.36 and earlier, it says:
```console
Option vf-del: -del is deprecated! Use -remove (removes by content instead of by index).
```
and SVP keeps working normally.

### Additional context
SVP has no source code available and new versions haven't been released on Linux since 2021, while mpv 0.37 came out in November 2023, making it unlikely to be fixed upstream any time soon.

I've made a dirty workaround by [forking mpv](https://github.com/xrun1/mpv-svp-fix) to re-add the `vf-del` option, and overriding the source of the mpv package in my flake + home-manager setup. Handling both the external mpv package and the one within SVP's (the mpv that gets used by SVP's in-GUI "Open file") gets complicated - here are the relevant parts:
```nix
# flake.nix

inputs = {
    mpvSockets.url = "github:wis/mpvSockets";
    mpvSockets.flake = false;
    mpvSvpFix.url = "github:xrun1/mpv-svp-fix/3d4bc22ad14fcb2f46a3ce6a71b4a7b9ade574ea";
    mpvSvpFix.flake = false;
};
# ...

# mpv.nix (imported as a home-manager module)  

{ config, pkgs, lib, inputs, ... }: {
    options.mpvCallArgs = lib.mkOption {
        type = with lib.types; attrsOf unspecified;
        default = [];
    };
    options.mpvScripts = lib.mkOption {
        type = with lib.types; listOf package;
        default = [];
    };
    
    config.programs.mpv = {
        enable = true;
        package = with pkgs; wrapMpv
            ((mpv-unwrapped.override config.mpvCallArgs).overrideAttrs {
                src = inputs.mpvSvpFix;
            })
            { scripts = config.mpvScripts; };
        config.script = ["${inputs.mpvSockets}/mpvSockets.lua"];
    };
    # ...
}

# svp.nix (imported as a home-manager module)

{ config, pkgs, lib, ... }: {
    home.packages = with pkgs; let
        removeMpv = from:
            lib.filter (pkg: pkg.meta.mainProgram or "" != "mpv") from;

        buildFHSEnv = attrs: pkgs.buildFHSEnv (attrs // { targetPkgs = pkgs:
            (removeMpv (attrs.targetPkgs pkgs)) ++
            [config.programs.mpv.package];
        });
    in [(svp.override { inherit buildFHSEnv; })];

    mpvCallArgs.vapoursynthSupport = true;
    programs.mpv.config.hr-seek-framedrop = "no";  # prevent desyncs on seek
}
``` 

### Notify maintainers

@xddxdd 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.7, NixOS, 24.05 (Uakari), 24.05.20231217.91a0070`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295429
