From: "luna-1024" <luna-1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libvdpau: cannot use tracing feature
Date: Fri, 30 Aug 2024 22:44:10 +0000
Message-ID: <338490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338490
X-GitHub-Login: luna-1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to use tracing to debug VDPAU applications (or verify that VDPAU is functional), `VDPAU_TRACE=1` fails to enable tracing, and instead results in an error that the library related to tracing cannot load.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use a system with a [GPU that supports VDPAU](https://wiki.archlinux.org/title/Hardware_video_acceleration#Installation). (I tested on a Intel + Nvidia hybrid graphics laptop, with PRIME offload, but those specifics should not be necessary.)
2. Ensure the correct VDPAU driver package for the specific GPU is installed into `hardware.opengl.extraPackages` (`hardware.graphics.extraPackages` on unstable)
3. Note note the [correct VDPAU_DRIVER variable value](https://wiki.archlinux.org/title/Hardware_video_acceleration#Configuring_VDPAU) for your GPU (for multiple GPU systems)
4. Start a nix shell with package `vdpauinfo`
5. Run: `VDPAU_DRIVER=<driver_here> VDPAU_TRACE=1 vdpauinfo` to see an error that the tracing library is not found.

You can also run: `VDPAU_DRIVER=<driver_here> VDPAU_TRACE=1 strace vdpauinfo` to see that it looks *solely* in `/run/opengl-driver/lib/vdpau` for the trace library.
### Expected behavior
VDPAU tracing should work.

The output of `VDPAU_DRIVER=nvidia VDPAU_TRACE=1 vdpauinfo` should contain something similar to the following at the beginning:
```
VDPAU capture: Enabled
vdp_imp_device_create_x11(0x634d5374c340, 0, -, -)
```
### Screenshots
N/A

### Additional context
`libvdpau` has a tracing feature to help debug issues with VDPAU. It is often used with the program that interfaces with the VDPAU, or `vdpauinfo` to diagnose issues. The tracing implementation is included in `libvdpau`, so no need to install a separate package.

The tracing is done by loading the shared library `libvdpau_trace.so` only when environment variable `VDPAU_TRACE` is set to 1, so that there is no tracing overhead when not needing to trace.  With how the library code is structured, it looks in the same directory as per GPU VDPAU driver, which is under `/run/opengl-driver/lib/vdpau`. However, the tracing library is not put in there because `libvdpau` itself is a library that does not need to be in `/run/opengl-driver` generally.

If we place `libvdpau` in `hardware.opengl.extraPackages`, it still does not work because the package derivation does not put the `libvdpau_trace.so` in the correct path for it to show up in the expected place under `/run/opengl-driver/lib/vdpau`. I do not think that even if the directory was correct, that this would be a great way to do it. Why should the base `libvdpau.so` happen to come along unnecessarily into the `/run/opengl-driver` libraries? Probably patch the code to look in the `libvdpau` store path for the tracing library.

### Notify maintainers
@vcunat

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.46, NixOS, 24.05 (Uakari), 24.05.20240819.f1bad50`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.3`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338490
