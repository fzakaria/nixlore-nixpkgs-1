From: "Ypnose" <Ypnose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: apache-directory-studio unable to run
Date: Fri, 09 Aug 2024 06:23:34 +0000
Message-ID: <333377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333377
X-GitHub-Login: Ypnose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`apache-directory-studio` can't be launched. I have this error :

```
java.lang.UnsatisfiedLinkError: Could not load SWT library. Reasons:
	no swt-pi4-gtk-4940r23 in java.library.path: /nix/store/krmmziid35mj6qpzdsbrbcfgvzpfnal5-webkitgtk-2.44.2+abi=4.0/lib:/usr/java/packages/lib:/usr/lib64:/lib64:/lib:/usr/lib
	no swt-pi4-gtk in java.library.path: /nix/store/krmmziid35mj6qpzdsbrbcfgvzpfnal5-webkitgtk-2.44.2+abi=4.0/lib:/usr/java/packages/lib:/usr/lib64:/lib64:/lib:/usr/lib
```

### Steps To Reproduce

Steps to reproduce the behavior:
1. Launch `apache-directory-studio` as usual
2. It says :

```
ApacheDirectoryStudio:
An error has occurred. See the log file
/home/foo/.eclipse/1465834203_linux_gtk_x86_64/configuration/1723184305864.log
```

### Expected behavior

The GUI should start. 

### Additional context

`apache-directory-studio` is installed with `home-manager`. It was working since October 2023.

### Fix

`swt` should be added to this line :

```
{ lib, stdenv, fetchurl, jdk, makeWrapper, autoPatchelfHook, makeDesktopItem, glib, libsecret, webkitgtk }:
```

And adding lines in this block does the trick :

```
    makeWrapper "$dest/ApacheDirectoryStudio" \
        "$out/bin/ApacheDirectoryStudio" \
        --prefix PATH : "${jdk}/bin" \
        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath ([ glib ])} \
        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath ([ swt ])} \
        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath ([ webkitgtk ])}
```

### Notify maintainers

@bjornfor 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.43, NixOS, 24.11 (Vicuna), 24.11.20240804.cb9a96f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/4cpakzyvfw1rmm9v5i3387x6jd2h1v86-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333377
