From: "gr4phite" <gr4phite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kaidan
Date: Thu, 14 Dec 2023 19:35:28 +0000
Message-ID: <274285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274285
X-GitHub-Login: gr4phite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *kaidan*

### Build log
```
error: builder for '/nix/store/b96r47bbiq0wiid1d97nhfd0pv9lhrj1-kaidan-0.8.0.drv' failed with exit code 2;
       last 10 log lines:
       > [ 71%] Building CXX object CMakeFiles/kaidan.dir/src/CredentialsGenerator.cpp.o
       > make[2]: *** [CMakeFiles/kaidan.dir/build.make:629: CMakeFiles/kaidan.dir/src/QrCodeDecoder.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > /build/source/src/QrCodeGenerator.cpp: In static member function 'static QImage QrCodeGenerator::generateQrCode(int, const QString&)':
       > /build/source/src/QrCodeGenerator.cpp:77:71: error: 'QR_CODE' is not a member of 'ZXing::BarcodeFormat'
       >    77 |                 ZXing::MultiFormatWriter writer(ZXing::BarcodeFormat::QR_CODE);
       >       |                                                                       ^~~~~~~
       > make[2]: *** [CMakeFiles/kaidan.dir/build.make:643: CMakeFiles/kaidan.dir/src/QrCodeGenerator.cpp.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:138: CMakeFiles/kaidan.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/b96r47bbiq0wiid1d97nhfd0pv9lhrj1-kaidan-0.8.0.drv'.
```
### Notify maintainers

@astro

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[ultra@titan:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.4, NixOS, 24.05 (Uakari), 24.05.20231204.2c7f3c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - channels(ultra): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274285
