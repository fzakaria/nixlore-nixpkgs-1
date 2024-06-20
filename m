From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] contributing: Explain how to run common tests
Date: Thu, 20 Jun 2024 02:31:00 +0000
Message-ID: <321145.patch.7c6396cbcd81@nixpkgs.nixlore.dev>
In-Reply-To: <321145@nixpkgs.nixlore.dev>
References: <321145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321145/commits/7c6396cbcd81046a555beb5591a91c61d8e8dfa6
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a beginning contributor, it is far from obvious where to find tests,
how to run individual tests locally for quick development, and which
tests do what. The new "Testing changes" section aims to help with all
of these.

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 CONTRIBUTING.md | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index f3dfae0563b3..e780b4161f8d 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -210,6 +210,15 @@ The last checkbox is about whether it fits the guidelines in this `CONTRIBUTING.
 This document details our standards for commit messages, reviews, licensing of contributions, etc...
 Everyone should read and understand these standards before submitting a pull request.
 
+### Testing changes
+
+To run the main types of tests locally:
+
+- Run [NixOS tests](https://nixos.org/manual/nixos/unstable/#sec-nixos-tests) with `nix-build -A nixosTests.<NAME>`, where `NAME` is the name of a specific test file
+- Run [global package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests) with `nix-build --attr PACKAGE pkgs/test/default.nix`, where `PACKAGE` is the package name
+- Run package-internal tests with `nix-build --attr pkgs.PACKAGE.passthru.tests`
+- Run library tests with `nix-build lib/tests/NAME.nix`
+
 ### Rebasing between branches (i.e. from master to staging)
 [rebase]: #rebasing-between-branches-ie-from-master-to-staging
 
