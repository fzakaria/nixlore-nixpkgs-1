From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pcsclite: switch to fetchFromGitlab
Date: Wed, 06 Dec 2023 18:24:48 +0000
Message-ID: <272529.patch.4988c9de4616@nixpkgs.nixlore.dev>
In-Reply-To: <272529@nixpkgs.nixlore.dev>
References: <272529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272529/commits/4988c9de461646b7f8cf7de5fb2be2fc22c5429c
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pcsclite/default.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
index 653825758d78..ca7f3de3fff6 100644
--- a/pkgs/tools/security/pcsclite/default.nix
+++ b/pkgs/tools/security/pcsclite/default.nix
@@ -1,6 +1,6 @@
 { stdenv
 , lib
-, fetchurl
+, fetchFromGitLab
 , autoreconfHook
 , autoconf-archive
 , flex
@@ -11,7 +11,7 @@
 , polkit
 , systemdLibs
 , IOKit
-, gitUpdater
+, nix-update-script
 , pname ? "pcsclite"
 , polkitSupport ? false
 }:
@@ -22,9 +22,12 @@ stdenv.mkDerivation rec {
 
   outputs = [ "bin" "out" "dev" "doc" "man" ];
 
-  src = fetchurl {
-    url = "https://pcsclite.apdu.fr/files/pcsc-lite-${version}.tar.bz2";
-    hash = "sha256-XtyvXUVEQDvatu4rXWwCxvl+pk7r8IJbjQ+mG6QX2to=";
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "rousseau";
+    repo = "PCSC";
+    rev = "refs/tags/${version}";
+    hash = "sha256-7NGlU4byGxtGBticewg8K4FUiDSQZAiB7Q/y+LaqKPo=";
   };
 
   configureFlags = [
@@ -62,9 +65,7 @@ stdenv.mkDerivation rec {
     ++ lib.optionals stdenv.isDarwin [ IOKit ]
     ++ lib.optionals polkitSupport [ dbus polkit ];
 
-  passthru.updateScript = gitUpdater {
-    url = "https://salsa.debian.org/rousseau/PCSC.git";
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Middleware to access a smart card using SCard API (PC/SC)";
