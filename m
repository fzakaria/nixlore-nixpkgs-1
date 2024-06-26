From: "virtu" <virtu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cjdns: update version (fixes pkg on aarch64)
Date: Wed, 26 Jun 2024 13:48:23 +0000
Message-ID: <322643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322643
X-GitHub-Login: virtu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


## Description of changes

A while back this package was marked as broken on aarch64 because of compilation errors. Some looking into revealed that some non-portable code was to blame: some minor parts of cjdns relied on char pointers being equivalent to signed integer pointers (which is the default on x86). I proposed a [PR](https://github.com/cjdelisle/cjdns/pull/1264) to fix the issue, which got merged today.

This PR updates the cjdns package to latest master, thereby making the package usable on aarch64 again.


## Things done


- Built on platform(s)
  - x86_64-linux
  - aarch64-linux
- Tested functionality on platform(s)
  - x86_64-linux
  - aarch64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/322643
base-commit: 379aaf8a882ce8b3d74d079ea48e72e88245d59c
