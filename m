From: "pete3n" <pete3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.aarch64-multiplatform.kismet
Date: Fri, 22 Dec 2023 23:28:47 +0000
Message-ID: <276165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276165
X-GitHub-Login: pete3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build .#pkgsCross.aarch64-multiplatform.kismet

### Build log

If withPython is the default true, build fails with:
```
       > checking python3 module: setuptools... no
       > configure: error: Missing python setuptools, if you would like to build without python entirely, use --disable-python-tools, otherwise install python setuptools for your python version
```
If withPython is false, build fails with:
```
       > ./configure: line 11058: pkg-config: command not found
       > ./configure: line 11059: pkg-config: command not found
       > checking for libpcap... yes
       > ./configure: line 11159: pkg-config: command not found
       > ./configure: line 11160: pkg-config: command not found
       > checking for protobuf... yes
       > checking for protoc... no
       > configure: error: missing google libprotobuf protoc compiler
```
If pkg-config binary path is set to aarch64 emulated binaries with:
```
  preConfigure = '' 
    export PATH=${pkg-config}/bin/:$PATH 
  ''; 
```
Then the build fails with:
```
       > checking for protoc... no
       > configure: error: missing google libprotobuf protoc compiler
```

If the protobuf compiler paths are set to the aarch64 emulated binaries with:
```
  configureFlags = [                       
    "--disable-wifi-coconut"  # Until https://github.com/kismetwireless/kismet/issues/478
    "--with-protoc=${protobuf}/bin/protoc"
    "--with-protocc=${protobufc}/bin/protoc-c" 
```
Then the build succeeds.

### Additional context

- A proposed solution with a package overlay and modified package is shown in this gist:
https://gist.github.com/pete3n/4d997ee43277d31e2d7ee2a987018f5f

- Submitted a pull request: https://github.com/NixOS/nixpkgs/pull276038 however that might night be appropriate to merge

### Notify maintainers

No maintainers in metadata, but: @hughobrien @NickCao

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.0-20-amd64, Debian GNU/Linux, 11 (bullseye), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

``` console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.66, NixOS, 23.11 (Tapir), 23.11.1697.781e2a9797ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/276165
