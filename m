From: "Sam Connelly" <myclevorname@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libtifiles2: 1.1.7 -> 1.1.8
Date: Thu, 02 Jan 2025 23:20:20 +0000
Message-ID: <370419.patch.08b5599f88e7@nixpkgs.nixlore.dev>
In-Reply-To: <370419@nixpkgs.nixlore.dev>
References: <370419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370419/commits/08b5599f88e752078e0ddd5ee772a62282f76abf
X-GitHub-Login: myclevorname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtifiles2/package.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libtifiles2/package.nix b/pkgs/by-name/li/libtifiles2/package.nix
index 6e2536604407..26db644b7fc5 100644
--- a/pkgs/by-name/li/libtifiles2/package.nix
+++ b/pkgs/by-name/li/libtifiles2/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchurl,
+  fetchFromGitHub,
   pkg-config,
   autoreconfHook,
   glib,
@@ -9,14 +9,19 @@
   libticonv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libtifiles2";
-  version = "1.1.7";
-  src = fetchurl {
-    url = "mirror://sourceforge/tilp/${pname}-${version}.tar.bz2";
-    sha256 = "10n9mhlabmaw3ha5ckllxfy6fygs2pmlmj5v6w5v62bvx54kpils";
+  version = "1.1.8";
+
+  src = fetchFromGitHub {
+    owner = "debrouxl";
+    repo = "tilibs";
+    rev = "aae5bcf4a6b7c653eaf1d80c752e74eff042b4b5";
+    hash = "sha256-W2SkOsqm3HJ3z6RHua5LQW6Mq1VQHGcouz0Cu/zENJE=";
   };
 
+  sourceRoot = finalAttrs.src.name + "/libtifiles/trunk";
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
@@ -39,4 +44,4 @@ stdenv.mkDerivation rec {
     ];
     platforms = with platforms; linux ++ darwin;
   };
-}
+})
