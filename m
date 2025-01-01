From: "glenernstrom" <glenernstrom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fiji/ImageJ crashing with File > Open
Date: Wed, 01 Jan 2025 20:30:42 +0000
Message-ID: <370030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370030
X-GitHub-Login: glenernstrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The package **fiji**, a package for scientific image analysis, crashes after launching the application when using File > Open. 

## Steps To Reproduce

Steps to reproduce the behavior:

1. Install fiji by either nix-env -i  or including pkgs.fiji in configuration.nix following a rebuild.
2.  Launch fiji by clicking on the fijji .desktop icon (in the KDE Plasma launcher)  or via the command line: $ fiji
3. The application launches, and the main toolbar appears.
4. Attempt to load an image from the toolbar menu: File > Open
5. Application crashes.

## Expected behavior

A file open dialog appear and does not unexpectedly quit.

## Screenshots

command line information that appears after launching:

[WARNING] 4 exceptions occurred during plugin discovery.
WARNING: An illegal reflective access operation has occurred
WARNING: Illegal reflective access by net.imagej.patcher.LegacyInjector (file:/nix/store/m8xsm1872jpjbl638j59kb8a8xhsbx03-fiji-20240614-2117/fiji/jars/ij1-patcher-1.2.6.jar) to method java.lang.ClassLoader.findLoadedClass(java.lang.String)
WARNING: Please consider reporting this to the maintainers of net.imagej.patcher.LegacyInjector
WARNING: Use --illegal-access=warn to enable warnings of further illegal reflective access operations
WARNING: All illegal access operations will be denied in a future release

and the error message after attempting to use File > Open:

(java:25755): GLib-GIO-ERROR **: 15:24:38.900: No GSettings schemas are installed on the system
Trace/breakpoint trap (core dumped)



## Additional context

- Running NixOS 24.11 with Plasma 6.2.4 x86_64 laptop with 32 GB RAM
- The crash occurs when running X11 or Wayland
- Other toolbar menu items appear to running working, except for File > Import, File > Open

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.68, NixOS, 24.11 (Vicuna), 24.11.20241230.3ffbbdb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/nj8ah8wp5sxbah6qmqarv8cg7yrg7f0b-source`


## Notify maintainers

@davisrichard437

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370030
