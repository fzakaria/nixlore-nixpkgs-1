From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libgit2: Test build of variants
Date: Sun, 18 Feb 2024 18:27:00 +0000
Message-ID: <289802.patch.7d4cc387c432@nixpkgs.nixlore.dev>
In-Reply-To: <289802@nixpkgs.nixlore.dev>
References: <289802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289802/commits/7d4cc387c4328f28aadce7490ad36503a4f720e5
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libgit2/default.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/libraries/libgit2/default.nix b/pkgs/development/libraries/libgit2/default.nix
index 957a146ce2a0..8453f3b3c23a 100644
--- a/pkgs/development/libraries/libgit2/default.nix
+++ b/pkgs/development/libraries/libgit2/default.nix
@@ -16,8 +16,21 @@
 , libgit2-glib
 , python3Packages
 , gitstatus
+, pkgs
 }:
 
+let
+  # TODO: move findVariants to pkgs.testers?
+  inherit (lib.strings) hasPrefix;
+  findVariants = name:
+    let prefix = "${name}_";
+    in
+      lib.recurseIntoAttrs
+        (lib.filterAttrs
+          (name: _v: hasPrefix prefix name)
+          pkgs
+        );
+in
 stdenv.mkDerivation rec {
   pname = "libgit2";
   version = "1.7.1";
@@ -70,6 +83,7 @@ stdenv.mkDerivation rec {
     inherit libgit2-glib;
     inherit (python3Packages) pygit2;
     inherit gitstatus;
+    variants = findVariants "libgit2";
   };
 
   meta = with lib; {
