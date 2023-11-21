From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `linux-zen` VP9 VAAPI decoding stutters heavily on RX 6000 series GPUs
Date: Tue, 21 Nov 2023 18:25:00 +0000
Message-ID: <269016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269016
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using `linux-zen` `6.6.0` and `6.6.1`, VP9 VAAPI decoding on RX 6000 series GPUs will hang, stutter, and glitch to an unwatchable state. This occurs across both firefox, mpv, wayland, and xorg. Which is why its making me feel like its a zen related issue. Installing `linux` `6.6.1` fixed the issue everywhere.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use `boot.kernelPackages = pkgs.linuxPackages_zen;` with `6.6.1` on a `RX6000` series GPU.
2. Run a command like `mpv video.mp4 --hwdec=vaapi` on a vp9 enabled video and watch the artifacting and stutters.
3. Now run `mpv video.mp4` without hardware decoding and see it work flawlessly.

### Expected behavior
Hardware decoding on `RX6000` series GPUs work without issue as on `linuxPackages_latest`'s `6.6.1`.

### Screenshots
Not screenshots, but a video of with and without hw decode: https://youtu.be/d88l8kfD3PM

### Additional context
Its a brand new GPU.

### Notify maintainers
@thiagokokada @JerrySM64

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

This is technically incorrect with regards to the kernel, as i have already changed it over.
```console
% nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.01 MiB download, 0.05 MiB unpacked):
  /nix/store/bbxdw4rgwwl3gnajri82yidr1nlsfskf-stdenv-linux
copying path '/nix/store/bbxdw4rgwwl3gnajri82yidr1nlsfskf-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.1, NixOS, 23.11 (Tapir), 23.11.20231121.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/11hm07gdcjrzrqv73ii0n3j7jiqnq23w-source`

```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269016
