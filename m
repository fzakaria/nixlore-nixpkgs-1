From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dfcldd: 1.3.4-1 -> 1.9.2
Date: Tue, 31 Dec 2024 15:09:19 +0000
Message-ID: <369697.patch.483b1b399a38@nixpkgs.nixlore.dev>
In-Reply-To: <369697@nixpkgs.nixlore.dev>
References: <369697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369697/commits/483b1b399a381c6c3549e96acecdd4730ec4089a
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dcfldd/package.nix | 35 ++++++++++++++++++++----------
 1 file changed, 23 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/dc/dcfldd/package.nix b/pkgs/by-name/dc/dcfldd/package.nix
index fff7ad203695..49b1c2a28088 100644
--- a/pkgs/by-name/dc/dcfldd/package.nix
+++ b/pkgs/by-name/dc/dcfldd/package.nix
@@ -1,27 +1,38 @@
 {
+  autoreconfHook,
+  fetchFromGitHub,
   lib,
+  pkg-config,
   stdenv,
-  fetchurl,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "dcfldd";
-  version = "1.3.4-1";
+  version = "1.9.2";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/dcfldd/dcfldd-${version}.tar.gz";
-    sha256 = "1y6mwsvm75f5jzxsjjk0yhf8xnpmz6y8qvcxfandavx59lc3l57m";
+  src = fetchFromGitHub {
+    owner = "resurrecting-open-source-projects";
+    repo = "dcfldd";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IRyc57UBsUgW8WALRhYSvT1rKIt27PBiT7MWCPJL0mY=";
   };
 
-  meta = with lib; {
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  meta = {
     description = "Enhanced version of GNU dd";
 
-    homepage = "https://dcfldd.sourceforge.net/";
+    homepage = "https://github.com/resurrecting-open-source-projects/dcfldd";
 
-    license = licenses.gpl2Plus;
+    license = lib.licenses.gpl2Plus;
 
-    platforms = platforms.all;
-    maintainers = with maintainers; [ qknight ];
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ qknight ];
     mainProgram = "dcfldd";
   };
-}
+})
