From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hdfview: exit on startup
Date: Fri, 06 Sep 2024 10:57:06 +0000
Message-ID: <340048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340048
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

hdfview could not start on last nixos-unstable

### Steps To Reproduce
open hdfview with command `HDFView`, it will crash with following output:
```
pure virtual method called
terminate called without an active exception
SLF4J: Class path contains multiple SLF4J providers.
SLF4J: Found provider [org.slf4j.simple.SimpleServiceProvider@51081592]
SLF4J: Found provider [org.slf4j.nop.NOPServiceProvider@7f9a81e8]
SLF4J: See https://www.slf4j.org/codes.html#multiple_bindings for an explanation.
SLF4J: Actual provider is of type [org.slf4j.simple.SimpleServiceProvider@51081592]
SWT OS.java Error: Failed to load swt-pi3, loading swt-pi4 as fallback.
Exception in thread "main" java.lang.UnsatisfiedLinkError: Could not load SWT library. Reasons:
no swt-pi4-gtk-4956r13 in java.library.path: /nix/store/lw2y1rjpcg9hhsh1c22bzc1xfyasd3ni-hdfview-3.3.1/lib/app
no swt-pi4-gtk in java.library.path: /nix/store/lw2y1rjpcg9hhsh1c22bzc1xfyasd3ni-hdfview-3.3.1/lib/app
no swt-pi4 in java.library.path: /nix/store/lw2y1rjpcg9hhsh1c22bzc1xfyasd3ni-hdfview-3.3.1/lib/app
Can't load library: /home/chn/.swt/lib/linux/x86_64/libswt-pi4-gtk-4956r13.so
Can't load library: /home/chn/.swt/lib/linux/x86_64/libswt-pi4-gtk.so
Can't load library: /home/chn/.swt/lib/linux/x86_64/libswt-pi4.so

at swt/org.eclipse.swt.internal.Library.loadLibrary(Library.java:346)
at swt/org.eclipse.swt.internal.Library.loadLibrary(Library.java:255)
at swt/org.eclipse.swt.internal.gtk.OS.<clinit>(OS.java:97)
at swt/org.eclipse.swt.internal.Converter.wcsToMbcs(Converter.java:209)
at swt/org.eclipse.swt.internal.Converter.wcsToMbcs(Converter.java:155)
at swt/org.eclipse.swt.widgets.Display.<clinit>(Display.java:169)
at hdf.view.HDFView.main(HDFView.java:2596)
```
### Notify maintainers

@jiegec

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
- system: `"x86_64-linux"`
- host os: `Linux 6.10.6-xanmod1, NixOS, 24.11 (Vicuna), 24.11`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.18.5`
- nixpkgs: `/nix/store/qh6hydm7iai2chzwwswapp9mda3whx33-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340048
