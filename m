From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] pkgdiff: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 08:48:50 +0000
Message-ID: <601199.patch.46661ac57d5d@nixpkgs.nixlore.dev>
In-Reply-To: <601199@nixpkgs.nixlore.dev>
References: <601199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601199/commits/46661ac57d5da72aa2c0aad83e25f5b0d4a53595
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pk/pkgdiff/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pk/pkgdiff/package.nix b/pkgs/by-name/pk/pkgdiff/package.nix
index 457238060ea2..345aa2016ec1 100644
--- a/pkgs/by-name/pk/pkgdiff/package.nix
+++ b/pkgs/by-name/pk/pkgdiff/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   makeWrapper,
+  bashNonInteractive,
   perl,
   wdiff,
 }:
@@ -18,8 +19,16 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-/xhORi/ZHC4B2z6UYPOvDzfgov1DcozRjX0K1WYrqXM=";
   };
 
-  buildInputs = [ perl ];
-  nativeBuildInputs = [ makeWrapper ];
+  strictDeps = true;
+  __structuredAttrs = true;
+  buildInputs = [
+    bashNonInteractive # Shebangs of java-dump.sh and rfcdiff-1.41-CUSTOM.sh
+    perl
+  ];
+  nativeBuildInputs = [
+    makeWrapper
+    perl # Runs Makefile.pl
+  ];
 
   dontBuild = true;
 
