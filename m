From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] colormake: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 08:48:46 +0000
Message-ID: <601199.patch.382ad62a8359@nixpkgs.nixlore.dev>
In-Reply-To: <601199@nixpkgs.nixlore.dev>
References: <601199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601199/commits/382ad62a835907928511da57b08b21f0bef5a643
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colormake/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/colormake/package.nix b/pkgs/by-name/co/colormake/package.nix
index 956426095036..c34e3b8948bc 100644
--- a/pkgs/by-name/co/colormake/package.nix
+++ b/pkgs/by-name/co/colormake/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  bashNonInteractive,
   perl,
 }:
 
@@ -9,7 +10,13 @@ stdenv.mkDerivation {
   pname = "colormake";
   version = "2.1.0";
 
-  buildInputs = [ perl ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    bashNonInteractive # Shebang of colormake
+    perl
+  ];
 
   src = fetchFromGitHub {
     owner = "pagekite";
