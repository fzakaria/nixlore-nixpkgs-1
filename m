From: "p32blo" <p32blo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `bruno` does not start correctly on nixos-23.11
Date: Tue, 02 Apr 2024 07:21:38 +0000
Message-ID: <300885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300885
X-GitHub-Login: p32blo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When Launching the application the window remains blank.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell nixpkgs/nixos-23.11#bruno`
2. `bruno`

### Expected behavior
The Application should start normally

### Screenshots
![bruno](https://github.com/NixOS/nixpkgs/assets/6619062/dbc62233-84ac-44d9-8524-6be05f129f25)

### Additional context

The console outputs the following erros:
```console
[10208:0402/081537.738868:ERROR:angle_platform_impl.cc(43)] Display.cpp:997 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:997 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[10208:0402/081537.739126:ERROR:gl_display.cc(508)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[10208:0402/081537.739244:ERROR:gl_display.cc(920)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
```
On `nixpkgs-unstable` it seems to be working.

### Notify maintainers
@water-sucks @lucasew @kashw2 @mattpolzin

### Metadata

I've tested both on Ubuntu and NixOS

**Ubuntu**
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-101-generic, Ubuntu, 20.04.6 LTS (Focal Fossa), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
output here
```
**NixOS**
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.82, NixOS, 23.11 (Tapir), 23.11.20240328.219951b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300885
