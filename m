From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] tclPackages: init
Date: Thu, 26 Sep 2024 19:19:16 +0000
Message-ID: <344716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344716
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Motivation: https://discourse.nixos.org/t/a-tcl-package-set/28071

A successor of #235614 with two key differences:

* I added a by-name hierarchy.
* I removed versioned sets. We can instead rely on the [stubs](https://wiki.tcl-lang.org/page/Stubs) mechanism (between minor versions at least). Versioned sets can be added later if we we find they are needed.

The treewide migration of existing packages is its own commit to make review easier.

To do:

* [x] Finish moving packages to tcl-modules
* [x] Documentation
* [ ] ~~Enable stubs on applicable packages.~~ Let's do this later so we avoid rebuilds in this PR.

---

Pinging people who expressed interest in this: @infinisil @nat-418 @andreabedini 
Pinging the tcl maintainer: @agbrooks 

---

> [!NOTE]
> ofborg will report some rebuilds because of the change in attrpaths, however the store hashes are the same. This pr should cause 0 actual rebuilds

---
GitHub: https://github.com/NixOS/nixpkgs/pull/344716
base-commit: 9c3c35d26bcfafaae6171feff822fa670babf239
