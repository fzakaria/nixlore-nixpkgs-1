From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `rerun` binary from `rerun-sdk` fail to start the standalone viewer and the web viewer
Date: Wed, 12 Jun 2024 16:55:45 +0000
Message-ID: <319165.c2163506240@nixpkgs.nixlore.dev>
In-Reply-To: <319165@nixpkgs.nixlore.dev>
References: <319165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319165#issuecomment-2163506240
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To begin with, I think we should split python3Packages.rerun-sdk's outputs, at the least, into [ "out" "bin" ]. Then you could use the full-featured binary from the top-level along with the python module

I was under the impression that python packages do not in general split the outputs. Thanks for mentioning that. My understanding is that in this case I can probably just ignore `rerun-sdk`'s bin and put `pkgs.rerun` in my devshell.

> Could something be wrong with your local X/Wayland set-up?

It could be, although I think the likelihood is low because

1. `pkgs.rerun` works as expected
2. I am not running Wayland
3. The `web-viewer` error message `rerun was not compiled with the 'web_viewer' feature` seems to suggest this is not about X

I tried the same, which leads to:
```console
$ nix flake metadata nixpkgs
Resolved URL:  github:NixOS/nixpkgs/nixpkgs-unstable
Locked URL:    github:NixOS/nixpkgs/e913ae340076bbb73d9f4d3d065c2bca7caafb16
Description:   A collection of packages for the Nix package manager
Path:          /nix/store/63lvc59rjz075kb1f11xww2x2xqpw1pn-source
Revision:      e913ae340076bbb73d9f4d3d065c2bca7caafb16
Last modified: 2024-06-11 16:38:24
```
and
```console
$ nix shell nixpkgs#python3Packages.rerun-sdk
$ rerun
Traceback (most recent call last):
  File "/nix/store/9ks8mlfihd9rcn2nvim56yq0ylbq03bj-python3.11-rerun-sdk-0.13.0/bin/.rerun-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
RuntimeError: winit EventLoopError: the requested operation is not supported by Winit -> the requested operation is not supported by Winit
```
and
```console
$ rerun --web-viewer ~/tmp/xarm/lerobot_xarm_lift_medium_image_episode_0.rrd
[2024-06-12T16:55:05Z INFO  re_data_source::load_file] Loading "/home/breakds/tmp/xarm/lerobot_xarm_lift_medium_image_episode_0.rrd"…
Traceback (most recent call last):
  File "/nix/store/9ks8mlfihd9rcn2nvim56yq0ylbq03bj-python3.11-rerun-sdk-0.13.0/bin/.rerun-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
RuntimeError: Can't host web-viewer - rerun was not compiled with the 'web_viewer' feature
```
I am not sure whether it is because the nixpkgs branch is too new.
