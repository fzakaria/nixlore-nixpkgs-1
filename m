From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tpm2-pytss: fixup revision in tests
Date: Thu, 26 Dec 2024 22:53:58 +0000
Message-ID: <368426.patch.a69a7908ce17@nixpkgs.nixlore.dev>
In-Reply-To: <368426@nixpkgs.nixlore.dev>
References: <368426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368426/commits/a69a7908ce1764f2c13448c60363c2627d131611
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a regression introduced by https://github.com/NixOS/nixpkgs/pull/356063
in which libtpms now replies with a new revision.

This was fixed upstream in
https://github.com/tpm2-software/tpm2-pytss/pull/593 but not available
in a release yet.

Fixes #368402
---
 pkgs/development/python-modules/tpm2-pytss/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/tpm2-pytss/default.nix b/pkgs/development/python-modules/tpm2-pytss/default.nix
index fe5a361f9d8b..7ca0bb688a41 100644
--- a/pkgs/development/python-modules/tpm2-pytss/default.nix
+++ b/pkgs/development/python-modules/tpm2-pytss/default.nix
@@ -4,6 +4,7 @@
   substituteAll,
   buildPythonPackage,
   fetchPypi,
+  fetchpatch,
   pythonOlder,
   asn1crypto,
   cffi,
@@ -37,6 +38,12 @@ buildPythonPackage rec {
     [
       # Fix hardcoded `fapi-config.json` configuration path
       ./fapi-config.patch
+      # libtpms (underneath swtpm) bumped the TPM revision
+      # https://github.com/tpm2-software/tpm2-pytss/pull/593
+      (fetchpatch {
+        url = "https://github.com/tpm2-software/tpm2-pytss/pull/593.patch";
+        hash = "sha256-CNJnSIvUQ0Yvy0o7GdVfFZ7kHJd2hBt5Zv1lqgOeoks=";
+      })
     ]
     ++ lib.optionals isCross [
       # pytss will regenerate files from headers of tpm2-tss.
