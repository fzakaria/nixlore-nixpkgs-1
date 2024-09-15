From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lutris fails to start Steam
Date: Sun, 15 Sep 2024 15:25:29 +0000
Message-ID: <342090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342090
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The lutris package also installs steam which can be opened from the UI. In a recent build it stopped working.

### Steps To Reproduce
Steps to reproduce the behavior:
1. open lutris
2. click on the start steam button (play button next to steam)
3. nothing happens.

### Expected behavior
It should open the steam app

### Logs
```console
❯ lutris
2024-09-15 18:47:55,460: Starting Lutris 0.5.17
ERROR: [Loader Message] Code 0 : vkCreateInstance: Found no drivers!
Cannot create Vulkan instance.
This problem is often caused by a faulty installation of the Vulkan driver or attempting to use a GPU that does not support Vulkan.
ERROR at /build/source/vulkaninfo/./vulkaninfo.h:456:vkCreateInstance failed with ERROR_INCOMPATIBLE_DRIVER
2024-09-15 18:47:55,577: ['vulkaninfo', '--summary'] command failed: Command '['vulkaninfo', '--summary']' returned non-zero exit status 1.
2024-09-15 18:47:55,578:  (1002:73bf 1eae:6701 amdgpu) Driver 24.2.2
2024-09-15 18:47:57,691: Runtime disabled by system configuration
2024-09-15 18:47:57,691: Accessing game config while runner wasn't given one.
2024-09-15 18:47:57,691: Accessing game config while runner wasn't given one.
lutris-wrapper: /usr/bin/steam
Started initial process 33803 from /usr/bin/steam
Start monitoring process.
bwrap: Can't find source path /etc/NIXOS: No such file or directory
Monitored process exited.
Initial process has exited (return code: 256)
All processes have quit
Exit with return code 256
2024-09-15 18:47:58,957: Shutting down Lutris
```
### install config
```nix
  home.packages = with pkgs; [
    (lutris.override {
      extraPkgs = pkgs: [
        wineWowPackages.stable
        gamescope
      ];
    })
```
### Notify maintainers

@Madouura

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.9, NixOS, 24.11 (Vicuna), 24.11.20240911.4f807e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.6`
 - channels(root): `""`
 - nixpkgs: `/nix/store/2pw5bsq1r80lcvvh2wp89m142nln1zpl-source`


```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342090
