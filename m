From: "TheMuso" <TheMuso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xorg using software rendering with nvidia drivers in NixOS unstable.
Date: Sat, 28 Sep 2024 04:40:23 +0000
Message-ID: <345017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345017
X-GitHub-Login: TheMuso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When updating to nixos-unstable commit 1925c603 and rebooting, my GNOME desktop using Xorg was not rendering as I previously remembered it. For example, switching workspaces didn't show the sliding animation that one would expect to see, rather the workspace changed as if there was no animation at all.

The xorg.xdriinfo utility reports that swrast was being used for direct rendering. Yes, I am ware the NVIDIA drivers do not use DRI, and xorg.xdriinfo normally reports as such when the NVIDIA drivers are fully functioning.  

### Steps To Reproduce
Steps to reproduce the behavior:
1. With recent NVIDIA hardware present in your system, Update to 1925c603, making sure your configuration installs and uses the nvidia-x11 driver as per the Nix OS wiki.
2. Try to use an application that uses OpenGL for rendering. a 3D rendered desktop like GNOME or KDE should be sufficient.
3. Start a nix shell with "nix-shell -p xorg.xdriinfo", and run xdriinfo to see that software rasterization is being used. 

### Expected behavior
OpenGL applications render correctly.

### Additional context
After looking through the nixos-unstable branch commit history, I found commit 6663591. I created a local branch, reverted that commit, and updated my flake to use the newly created branch. After a reboot, GNOME behaves correctly, and xdriinfo reports no direct rendering support, as it should.  

### Notify maintainers
@kiskae @edwtjo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[themuso@barton:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.0, NixOS, 24.11 (Vicuna), 24.11.20240928.8d1ec5c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.7`
 - channels(root): `""`
 - nixpkgs: `/nix/store/13lzd03yc1jdgv47nygm3sq1spvp3xyl-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345017
