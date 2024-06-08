From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] flite: add version test
Date: Sat, 08 Jun 2024 21:43:04 +0000
Message-ID: <318370.patch.fea7be8dcb50@nixpkgs.nixlore.dev>
In-Reply-To: <318370@nixpkgs.nixlore.dev>
References: <318370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318370/commits/fea7be8dcb5065e7cc181be2d314579da157138a
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flite/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fl/flite/package.nix b/pkgs/by-name/fl/flite/package.nix
index 45820442050e..3c3ad2b636a2 100644
--- a/pkgs/by-name/fl/flite/package.nix
+++ b/pkgs/by-name/fl/flite/package.nix
@@ -2,23 +2,24 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  alsa-lib,
   fetchpatch,
+  alsa-lib,
   libpulseaudio,
+  testers,
   audioBackend ? "pulseaudio",
 }:
 assert lib.assertOneOf "audioBackend" audioBackend [
   "alsa"
   "pulseaudio"
 ];
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "flite";
   version = "2.2";
 
   src = fetchFromGitHub {
     owner = "festvox";
     repo = "flite";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-Tq5pyg3TiQt8CPqGXTyLOaGgaeLTmPp+Duw3+2VAF9g=";
   };
 
@@ -48,10 +49,18 @@ stdenv.mkDerivation rec {
   # make[1]: *** No rule to make target 'flite_voice_list.c', needed by 'all'.  Stop
   enableParallelBuilding = false;
 
-  meta = with lib; {
+  passthru = {
+    tests.version = testers.testVersion {
+      # `flite` does have a `--version` command, but it returns 1
+      command = "flite --help";
+      package = finalAttrs.finalPackage;
+    };
+  };
+
+  meta = {
     description = "Small, fast run-time speech synthesis engine";
     homepage = "http://www.festvox.org/flite/";
     license = lib.licenses.bsdOriginal;
     maintainers = with lib.maintainers; [ getchoo ];
   };
-}
+})
