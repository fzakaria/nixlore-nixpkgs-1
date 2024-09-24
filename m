From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: frigate requires ffmpeg-full
Date: Tue, 24 Sep 2024 03:54:25 +0000
Message-ID: <344114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344114
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The frigate module adds `ffmpeg-headless` to the systemd service path, but ffmpeg from that package does not compile some filters, such as `scale_cuda`. As a result, `ffmpeg` crashes when executed by frigate (on my machine with Nvidia GPU). Replacing `ffmpeg-headless` with `ffmpeg-full` fixes the problem.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable frigate with option ` hwaccel_args = "preset-nvidia-h264"` on a system with Nvidia GPU, and add a camera configuration.
2. Open the web ui for frigate. Observe that there is no camera output. The log file indicates that ffmpeg crashes because the filter `scale_cuda` is missing. (` ERROR   : [AVFilterGraph @ 0x10e3a040] No such filter: 'scale_cuda'`)

### Expected behavior
frigate show the camera, and ffmpeg does not crash.

### Additional context
The output of `nix-shell -p ffmpeg-headless "ffmpeg -filters"` does not contain `scale_cuda`. But the output of `nix-shell -p ffmpeg-full --run "ffmpeg -filters"` does.

Also, a simple workaround is
```
systemd.services.frigate.path = lib.mkBefore [ pkgs.ffmpeg-full ];
```
If there is a good reason to not use `ffmpeg-full` by default, maybe there could be a module option, where users can choose their ffmpeg package?

### Notify maintainers

@NickCao

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.51, NixOS, 24.05 (Uakari), 24.05.20240918.dbebdd6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/2bgr2mxzslxfn3cd4ifjw7s68x91dki5-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344114
