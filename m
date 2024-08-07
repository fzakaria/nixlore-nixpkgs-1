From: "BarrOff" <BarrOff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] add ypbind-mt package
Date: Wed, 07 Aug 2024 22:00:40 +0000
Message-ID: <333099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333099
X-GitHub-Login: BarrOff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the first time I submit a pull request to nixpkgs.
I read and tried to adhere to the contributing guidelines on a best effort basis.
If there is still something wrong/missing or needs change I will gladly update the PR.

## Description of changes

This pull request adds the package *ypbind-mt* which contains the `ypbind` binary needed for [NIS](https://en.wikipedia.org/wiki/Network_Information_Service) clients to bind to NIS servers.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)

## Misc

The company I work at is using NIS/YP and the necessary tools are still missing in nixpkgs.
This is intended to be the first in a series of packages needed to create usable NIS clients (yp-tools and libnss_nis will follow).
This deviation was created and successfully built/used on a NixOS machine.

A few changes to the Makefile for manpages are necessary.
 I did not find a way to prevent xmllint from trying to access the network.
Maybe there is a better way than commenting out the respective lines using `sed`?

Best regards
BarrOff

---
GitHub: https://github.com/NixOS/nixpkgs/pull/333099
base-commit: c1350d7b9d4b04131cf2979e77fec9bfa47213a4
