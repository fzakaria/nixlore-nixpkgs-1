From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nividia driver 545.29.06 has issues when hotplugging monitor
Date: Wed, 17 Jan 2024 03:15:39 +0000
Message-ID: <281449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281449
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
On Nvidia driver version 545.29.06, using modesetting, and thus drm (required for wayland and sway), you can get into a state where the monitor is unable to come back on (always black).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use latest nvidia drive
2. Turn on modesetting
3. Use sway (or at least wayland)
4. Turn off monitor (or disconnect), and turn back on

### Expected behavior
Output should return to the screen

### Screenshots
No screenshots, but logs:
```
[drm:nv_drm_atomic_commit [nvidia_drm]] *ERROR* [nvidia-drm] [GPU ID 0x00002d00] Flip event timeout on head 3
```

### Additional context
The nvidia forum has a driver patch and solution here:
https://forums.developer.nvidia.com/t/545-29-06-18-1-flip-event-timeout-error-on-startup-shutdown-and-sometimes-suspend-wayland-unusable/274788/22

### Notify maintainers
@abbradar 

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.13, NixOS, 24.05 (Uakari), 24.05.20240107.24fe8bb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/etc/nixpath/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281449
