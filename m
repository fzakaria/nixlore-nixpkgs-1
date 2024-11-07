From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bruteforce-luks: clean up meta and fetch
Date: Thu, 07 Nov 2024 17:54:23 +0000
Message-ID: <354284.patch.9fac7d8abe17@nixpkgs.nixlore.dev>
In-Reply-To: <354284@nixpkgs.nixlore.dev>
References: <354284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354284/commits/9fac7d8abe17be0775f0c5f07d80792a2118d7d4
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/bruteforce-luks/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/security/bruteforce-luks/default.nix b/pkgs/tools/security/bruteforce-luks/default.nix
index 2a8b4b594b0d..3e615dafe839 100644
--- a/pkgs/tools/security/bruteforce-luks/default.nix
+++ b/pkgs/tools/security/bruteforce-luks/default.nix
@@ -11,10 +11,10 @@ stdenv.mkDerivation rec {
   version = "1.4.1";
 
   src = fetchFromGitHub {
-    sha256 = "sha256-t07YyfCjaXQs/OMekcPNBT8DeSRtq2+8tUpsPP2pG7o=";
-    rev = version;
-    repo = "bruteforce-luks";
     owner = "glv2";
+    repo = "bruteforce-luks";
+    rev = version;
+    hash = "sha256-t07YyfCjaXQs/OMekcPNBT8DeSRtq2+8tUpsPP2pG7o=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
@@ -24,8 +24,8 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  meta = with lib; {
-    inherit (src.meta) homepage;
+  meta = {
+    homepage = "https://github.com/glv2/bruteforce-luks";
     description = "Cracks passwords of LUKS encrypted volumes";
     mainProgram = "bruteforce-luks";
     longDescription = ''
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
       knowing anything about it would take way too much time (unless the
       password is really short and/or weak). It can also use a dictionary.
     '';
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
   };
 }
