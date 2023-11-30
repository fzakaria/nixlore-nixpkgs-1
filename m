From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ffmpeg always throws segmentation fault at conversion
Date: Thu, 30 Nov 2023 23:44:12 +0000
Message-ID: <271313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271313
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
FFmpeg crashes with a segmentation fault error when trying to convert any video or audio file, regardless of the input or output format, codec, or filter options.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `ffmpeg` with `clang version 16.0.6`
2. Run any conversion command, such as `ffmpeg -i input.mp4 output.mp3`
3. Observe that FFmpeg exits with a segmentation fault error as soon as the conversion process begins.

### Expected behavior
Successful conversion, provided valid arguments are used

### Additional context
Using ffmpeg built with `clang version 16.0.6` always causes this issue while ffmpeg built with `clang version 11.1.0` does not

### Notify maintainers
@Atemu

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.1.0, macOS 14.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271313
