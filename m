From: "abueide" <abueide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zed-editor vulkan errors on non-nixos distros
Date: Tue, 27 Aug 2024 18:18:41 +0000
Message-ID: <337761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337761
X-GitHub-Login: abueide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

Running zed on my laptop running pop os with nix installed.

andrea@korra:~/code/natea/infra$ zed --version
Zed  – /nix/store/bzyg6rzyzynf0x1pnf3dniyb0s3g9ijb-zed-0.149.5/libexec/zed-editor

andrea@korra:~/code/natea/infra$ zed --foreground
[2024-08-27T13:07:26-05:00 ERROR blade_graphics::hal::init] Instance extension "VK_KHR_get_physical_device_properties2" is not supported

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Ubuntu / PopOS
2. Install nix package manager
3. nix-shell -p zed-editor
4. zed --foreground

### Expected behavior
zed runs with no vulkan errors

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
system info & vulkaninfo
https://gist.github.com/abueide/9fd45c7cf15ba4d158471897eba6e11d

### Notify maintainers
@GaetanLepage
@niklaskorz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
andrea@korra:~$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/2i8ml3prk338gmf6zfzy6z1pazifdy57-nix-info
copying path '/nix/store/2i8ml3prk338gmf6zfzy6z1pazifdy57-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.3-76060903-generic, Pop!_OS, 22.04 LTS, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.3`
 - nixpkgs: `/nix/store/p9sy5nf9jdwj69gmr3c3n03npzr5kkqi-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337761
