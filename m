From: "i-can-not-program" <i-can-not-program@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cemu
Date: Sat, 17 Feb 2024 01:01:07 +0000
Message-ID: <289416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289416
X-GitHub-Login: i-can-not-program
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *cemu*

### Build log
```
error: builder for '/nix/store/mxmjp17sfaa99r10vfvda34yp25vn5xd-cemu-2.0-65.drv' failed with exit code 2;
       last 10 log lines:
       > [ 18%] Building CXX object src/imgui/CMakeFiles/imguiImpl.dir/imgui_impl_opengl3.cpp.o
       > [ 18%] Building CXX object src/imgui/CMakeFiles/imguiImpl.dir/__/__/dependencies/imgui/imgui_widgets.cpp.o
       > /build/source/src/imgui/imgui_extension.cpp: In function 'void ImGui_UpdateWindowInformation(bool)':
       > /build/source/src/imgui/imgui_extension.cpp:133: error: 'struct ImGuiIO' has no member named 'ImeWindowHandle'
       >   133 |         io.ImeWindowHandle = nullptr;
       >       |
       > make[2]: *** [src/imgui/CMakeFiles/imguiImpl.dir/build.make:125: src/imgui/CMakeFiles/imguiImpl.dir/imgui_extension.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:703: src/imgui/CMakeFiles/imguiImpl.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/mxmjp17sfaa99r10vfvda34yp25vn5xd-cemu-2.0-65.drv'.
```
### Additional context

In ImGui changelog for 1.90.2:
`Commented out ImGuiIO::ImeWindowHandle obsoleted in 1.87 in favor of writing to void* ImGuiViewport::PlatformHandleRaw`

### Notify maintainers

cc @zhaofengli @baduhai

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.77, NixOS, 24.05 (Uakari), 24.05.20240215.a4d4fe8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289416
