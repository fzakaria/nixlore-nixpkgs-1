From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cie-middleware-linux: jre segfault on 24.11
Date: Thu, 09 Jan 2025 18:29:19 +0000
Message-ID: <372448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372448
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

cieid segfaults the JRE when adding a new CIE

## Steps To Reproduce

Steps to reproduce the behavior:

1. Open cieid
2. Connect a card reader
3. Insert the pin
4. Press "Abbina"
5. About two thirds of the way, I get a JRE segfault
```
#
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x00007f38aa5fc28d, pid=1237138, tid=1237200
#
# JRE version: OpenJDK Runtime Environment (21.0.5+1) (build 21.0.5+1-nixos)
# Java VM: OpenJDK 64-Bit Server VM (21.0.5+1-nixos, mixed mode, sharing, tiered, compressed oops, compressed class ptrs, g1 gc, linux-amd64)
# Problematic frame:
# C  [libcrypto.so.3+0x1fc28d]  EVP_DigestUpdate+0xd
#
# Core dump will be written. Default location: Core dumps may be processed with "/nix/store/2psnkmli9n3gqxj219jdvxfaafpnlsn9-systemd/lib/systemd/systemd-coredump %P %u %g %s %t %c %h" (or dumping to /home/fgaz/core.1237138)
#
# An error report file with more information is saved as:
# /home/fgaz/hs_err_pid1237138.log
#
# If you would like to submit a bug report, please visit:
#   https://bugreport.java.com/bugreport/crash.jsp
# The crash happened outside the Java Virtual Machine in native code.
# See problematic frame for where to report the bug.
#
Aborted (core dumped)
```
(I'd include the .log file but it probably contains sensitive data)

## Expected behavior

The card is added

## Screenshots

## Additional context

cie-middleware-linux is also broken on master: #372444

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.67, NixOS, 24.11 (Vicuna), 24.11.712148.edf04b75c13c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"disko, nixos-24.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@rnhmjoj

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372448
