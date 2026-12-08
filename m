From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] haskell.compiler.microhs: find the path of mhs on FreeBSD
Date: Tue, 08 Dec 2026 20:11:00 +0000
Message-ID: <599558.patch.a76a4ef83071@nixpkgs.nixlore.dev>
In-Reply-To: <599558@nixpkgs.nixlore.dev>
References: <599558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599558/commits/a76a4ef830711f3f554ee468a2b5d3bcccb91a7a
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/development/compilers/microhs/common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/microhs/common.nix b/pkgs/development/compilers/microhs/common.nix
index d8f6b9041df6..b686066701c1 100644
--- a/pkgs/development/compilers/microhs/common.nix
+++ b/pkgs/development/compilers/microhs/common.nix
@@ -11,6 +11,7 @@
   pkgsBuildBuild,
   callPackage,
   fetchFromGitHub,
+  fetchpatch2,
   microhs-boot,
   stdenv,
   versionCheckHook,
@@ -30,6 +31,11 @@ let
     patches = [
       ./patches/hugs.patch
       ./patches/hugs-viewpatterns.patch
+      (fetchpatch2 {
+        name = "freebsd-executable-path.patch";
+        url = "https://github.com/augustss/MicroHs/commit/7fdb9aae442345ba80a7371d04289852a5f7b9e2.patch?full_index=1";
+        hash = "sha256-wImJBSk3BRyoU1Do2nI9bLubAxNBO3Hjnj63fHT9aT4=";
+      })
     ];
 
     # The source contains pre-compiled files
