From: "mikidep" <mikidep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package qdigidoc: cannot sign with SmartID
Date: Tue, 30 Apr 2024 07:21:00 +0000
Message-ID: <307927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307927
X-GitHub-Login: mikidep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using package qdigidoc, signing with SmartID fails with an SSL certificate error. I suspect that this requires a package update.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run nixpkgs#qdigidoc`
2. In the signature page, load a file for signing.
3. From the bottom right dropdown, select "SIGN WITH SMART-ID".
4. Click on the button and insert correct personal code.

### Expected behavior
The signing procedure should progress.

### Actual behavior

A dialog pops up with the message:
> SSL handshake failed. Check the proxy settings of your computer or software upgrades

In the command line logs, the following log appears:
```console
SSL Error: "The issuer certificate of a locally looked up certificate could not be found" ("DigiCert Global G2 TLS RSA SHA256 2020 CA1")
```
### Full log
```console
Failed to parse public key
QObject: Cannot create children for a parent that is in a different thread.
(Parent is QSigner(0x264da30), parent's thread is QThread(0x22d3ee0), current thread is QSigner(0x264da30)
Loading: "opensc-pkcs11.so"
"OpenSC Project                   (2.20)" 
 "OpenSC smartcard framework       (0.25)" 
 Flags: 0
2024-04-30T07:12:03Z I [X509CertStore.cpp:63] - Loaded 58 certificates into TSL certificate store.
TSL loading finished
SSL Error: "The issuer certificate of a locally looked up certificate could not be found" ("DigiCert Global G2 TLS RSA SHA256 2020 CA1")
RIA.SmartID: "SSL handshake failed. Check the proxy settings of your computer or software upgrades."
```
### Additional context

This happens regardless of using `nix shell`, `nix run`, or installing via Home Manager.

### Notify maintainers

@mmahut
@yana

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.6, NixOS, 24.05 (Uakari), 24.05.20240416.66adc1e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/6bf943g0mlhymyffs9dflzgc78r93s60-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/307927
