From: "toasted-cornkernels" <toasted-cornkernels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: graalvm-ce
Date: Thu, 02 Jan 2025 20:13:11 +0000
Message-ID: <370355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370355
X-GitHub-Login: toasted-cornkernels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build `graalvm-ce`, version `23.0.0`.
```
$ nix build github:NixOS/nixpkgs/464fe85#graalvm-ce
```
[464fe85](https://github.com/NixOS/nixpkgs/commit/464fe85c27bd5761781a2773526ef9c1b0184dda) is the latest revision of `nixpkgs-24.11-darwin` at the time of writing.

## Build log

Build Log
```
$ nix build github:NixOS/nixpkgs/464fe85#graalvm-ce
error: builder for '/nix/store/c2p35drcjxmxnq6pp8b65a9qa074jpc3-graalvm-ce-23.0.0.drv' failed with exit code 1;
       last 25 log lines:
       > ld: warning: object file (/nix/store/n6aax4jiha3vgicsc9030c1zp970bzjm-graalvm-ce-23.0.0/lib/static/darwin-amd64/libjava.a(java_props_macosx.o)) was built for newer macOS version (11.0) than being linked (10.12)
       > ld: warning: object file (/nix/store/n6aax4jiha3vgicsc9030c1zp970bzjm-graalvm-ce-23.0.0/lib/static/darwin-amd64/libjava.a(java_props_md.o)) was built for newer macOS version (11.0) than being linked (10.12)
       > ld: warning: object file (/nix/store/n6aax4jiha3vgicsc9030c1zp970bzjm-graalvm-ce-23.0.0/lib/static/darwin-amd64/libjava.a(jio.o)) was built for newer macOS version (11.0) than being linked (10.12)
       > ld: warning: object file (/nix/store/n6aax4jiha3vgicsc9030c1zp970bzjm-graalvm-ce-23.0.0/lib/static/darwin-amd64/libjava.a(jni_util.o)) was built for newer macOS version (11.0) than being linked (10.12)
       > ld: warning: object file (/nix/store/n6aax4jiha3vgicsc9030c1zp970bzjm-graalvm-ce-23.0.0/lib/static/darwin-amd64/libjava.a(jni_util_md.o)) was built for newer macOS version (11.0) than being linked (10.12)
       > ld: warning: object file (/nix/store/n6aax4jiha3vgicsc9030c1zp970bzjm-graalvm-ce-23.0.0/lib/static/darwin-amd64/libjava.a(path_util.o)) was built for newer macOS version (11.0) than being linked (10.12)
       > Undefined symbols for architecture x86_64:
       >   "____chkstk_darwin", referenced from:
       >       _InflateFully in libzip.a(zip_util.o)
       >       _checkCPUFeatures in liblibchelper.a(cpuid.o)
       >       _readBytes in libjava.a(io_util.o)
       >       _writeBytes in libjava.a(io_util.o)
       >       _collapse in libjava.a(path_util.o)
       > ld: symbol(s) not found for architecture x86_64
       > clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
       >   at org.graalvm.nativeimage.builder/com.oracle.svm.hosted.image.NativeImageViaCC.handleLinkerFailure(NativeImageViaCC.java:204)
       >         at org.graalvm.nativeimage.builder/com.oracle.svm.hosted.image.NativeImageViaCC.runLinkerCommand(NativeImageViaCC.java:154)
       >    at org.graalvm.nativeimage.builder/com.oracle.svm.hosted.image.NativeImageViaCC.write(NativeImageViaCC.java:115)
       >       at org.graalvm.nativeimage.builder/com.oracle.svm.hosted.NativeImageGenerator.doRun(NativeImageGenerator.java:761)
       >     at org.graalvm.nativeimage.builder/com.oracle.svm.hosted.NativeImageGenerator.run(NativeImageGenerator.java:554)
       >       at org.graalvm.nativeimage.builder/com.oracle.svm.hosted.NativeImageGeneratorRunner.buildImage(NativeImageGeneratorRunner.java:528)
       >    at org.graalvm.nativeimage.builder/com.oracle.svm.hosted.NativeImageGeneratorRunner.build(NativeImageGeneratorRunner.java:711)
       >         at org.graalvm.nativeimage.builder/com.oracle.svm.hosted.NativeImageGeneratorRunner.start(NativeImageGeneratorRunner.java:139)
       >         at org.graalvm.nativeimage.builder/com.oracle.svm.hosted.NativeImageGeneratorRunner.main(NativeImageGeneratorRunner.java:94)
       >
       For full logs, run 'nix log /nix/store/c2p35drcjxmxnq6pp8b65a9qa074jpc3-graalvm-ce-23.0.0.drv'.
```
## Additional context

## Metadata
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 24.2.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
## Notify maintainers

---
@thiagokokada

Note for maintainers: Please tag this issue in your PR.
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370355
