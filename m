From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] irods: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:33:01 +0000
Message-ID: <601015.patch.49f94cb7a1ea@nixpkgs.nixlore.dev>
In-Reply-To: <601015@nixpkgs.nixlore.dev>
References: <601015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601015/commits/49f94cb7a1eac9c30cb0ded8832068af02d0562e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irods/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ir/irods/package.nix b/pkgs/by-name/ir/irods/package.nix
index bee151186570..4638c9a8f317 100644
--- a/pkgs/by-name/ir/irods/package.nix
+++ b/pkgs/by-name/ir/irods/package.nix
@@ -2,10 +2,12 @@
   lib,
   llvmPackages,
   fetchFromGitHub,
+  bashNonInteractive,
   cmake,
   ninja,
   bison,
   flex,
+  python3,
   libarchive,
   pam,
   unixodbc,
@@ -31,6 +33,9 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-gYwuXWRf5MZv3CTUq/RDlU9Ekbw4jZJmSgWRBKqdKJo=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     ninja
@@ -39,6 +44,9 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of packaging/*.sh, scripts/*.sh and hello.template
+    python3 # Shebangs of scripts/*.py
+    flex # FlexLexer.h
     libarchive
     pam
     unixodbc
