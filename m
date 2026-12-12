From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ammonite: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:37:55 +0000
Message-ID: <601270.patch.b231dc4ad6b8@nixpkgs.nixlore.dev>
In-Reply-To: <601270@nixpkgs.nixlore.dev>
References: <601270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601270/commits/b231dc4ad6b8c4b015d670325e8590761e704dc6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ammonite/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/tools/ammonite/default.nix b/pkgs/development/tools/ammonite/default.nix
index b682fcb2044c..84d41a3d4ff8 100644
--- a/pkgs/development/tools/ammonite/default.nix
+++ b/pkgs/development/tools/ammonite/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   jre,
   writeShellApplication,
   common-updater-scripts,
@@ -45,6 +46,12 @@ let
         inherit hash;
       };
 
+      strictDeps = true;
+      __structuredAttrs = true;
+
+      # Shebang of bin/amm
+      buildInputs = [ bashNonInteractive ];
+
       dontUnpack = true;
 
       # ammonite.AmmoniteMain is class-file 55, so an older jre fails the install
