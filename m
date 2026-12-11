From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] requireFile: set outputHashAlgo to null for SRI hashes
Date: Fri, 11 Dec 2026 13:47:15 +0000
Message-ID: <600808.patch.42b12d7a7d89@nixpkgs.nixlore.dev>
In-Reply-To: <600808@nixpkgs.nixlore.dev>
References: <600808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600808/commits/42b12d7a7d89062efec355ae85a200ff33a6f149
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

requireFile used "" for SRI hashes, unlike other fetchers, which use
null. update-source-version treats "" as a missing hash algorithm, so it
failed on every requireFile source with an SRI hash.

This changes .drv paths but not output paths.
---
 pkgs/build-support/trivial-builders/default.nix          | 2 +-
 pkgs/build-support/trivial-builders/test/requireFile.nix | 3 +++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index dcd69ab5f1dc..dfb6b3118031 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -984,7 +984,7 @@ rec {
             "sha256"
           else
             "sha1";
-        hashAlgo_ = if hash != null then "" else hashAlgo;
+        hashAlgo_ = if hash != null then null else hashAlgo;
         hash_ =
           if hash != null then
             hash
diff --git a/pkgs/build-support/trivial-builders/test/requireFile.nix b/pkgs/build-support/trivial-builders/test/requireFile.nix
index da06e73646d1..12798a0508d3 100644
--- a/pkgs/build-support/trivial-builders/test/requireFile.nix
+++ b/pkgs/build-support/trivial-builders/test/requireFile.nix
@@ -19,4 +19,7 @@ in
 assert lib.assertMsg (
   requireFile-native.name == name && requireFile-static.name == name
 ) "requireFile derivation name must be the same across different package sets";
+assert lib.assertMsg (
+  requireFile-native.drvAttrs.outputHashAlgo == null
+) "requireFile must set outputHashAlgo to null for SRI hashes, like other fetchers";
 emptyFile
