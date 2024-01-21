From: "haru02w" <haru02w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nvidia-vaapi-driver
Date: Sun, 21 Jan 2024 22:59:52 +0000
Message-ID: <282716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282716
X-GitHub-Login: haru02w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build /nix/store/wxz34yi2w55cy0yvk3avs8awd8n4d2g7-nvidia-vaapi-driver-0.0.11.drv`
Somehow, `nix build nixpkgs#nvidia-vaapi-driver` builds fine though
This issue appeared after [this](https://github.com/NixOS/nixpkgs/commit/8ae7c0e4333357288dc0ce3b6ae2c1685bf11fe0) commit
### Build log
```
❯ nix-build /nix/store/wxz34yi2w55cy0yvk3avs8awd8n4d2g7-nvidia-vaapi-driver-0.0.11.drv --show-trace
this derivation will be built:
  /nix/store/wxz34yi2w55cy0yvk3avs8awd8n4d2g7-nvidia-vaapi-driver-0.0.11.drv
building '/nix/store/wxz34yi2w55cy0yvk3avs8awd8n4d2g7-nvidia-vaapi-driver-0.0.11.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/1i6xa5i78x6ls7c30y0k3lazl1cs8kmp-source
source root is source
Running phase: patchPhase
applying patch /nix/store/6i7fl1ip1j4byc0rhwwfj73aqj6g5sx4-0001-hardcode-install_dir.patch
patching file meson.build
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: glibPreInstallPhase
Running phase: installPhase
no Makefile or custom installPhase, doing nothing
Running phase: glibPreFixupPhase
Running phase: fixupPhase
/nix/store/9idj7kdhvm2m5ly0d6mnsalgsnnfccla-stdenv-linux/setup: line 326: /nix/store/8ww1xd1vkm9m4xvi4gdxjr0qw7l78l50-nvidia-vaapi-driver-0.0.11/lib/dri/nvidia_drv_video.so: No such file or directory
/nix/store/9idj7kdhvm2m5ly0d6mnsalgsnnfccla-stdenv-linux/setup: line 327: read: : invalid file descriptor specification
/nix/store/9idj7kdhvm2m5ly0d6mnsalgsnnfccla-stdenv-linux/setup: line 328: fd: ambiguous redirect
error: builder for '/nix/store/wxz34yi2w55cy0yvk3avs8awd8n4d2g7-nvidia-vaapi-driver-0.0.11.drv' failed to produce output path for output 'out' at '/nix/store/wxz34yi2w55cy0yvk3avs8awd8n4d2g7-nvidia-vaapi-driver-0.0.11.drv.chroot/nix/store/8ww1xd1vkm9m4xvi4gdxjr0qw7l78l50-nvidia-vaapi-driver-0.0.11'
```
### Additional context

You can reproduce this error by running `nix flake update` on my [config](https://github.com/haru02w/nixos-dotfiles) and build the "zephyrus" target.

### Notify maintainers
[vcunat](https://github.com/vcunat)

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.1-zen1, NixOS, 23.11 (Tapir), 23.11.20240117.8bf65f1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/ch82i0ka6gw80amas17rfy392yyidpsf-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282716
