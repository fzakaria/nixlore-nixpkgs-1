From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bakelite: clean up and provide update script
Date: Sun, 09 Feb 2025 17:48:05 +0000
Message-ID: <380685.patch.00594b6f98c0@nixpkgs.nixlore.dev>
In-Reply-To: <380685@nixpkgs.nixlore.dev>
References: <380685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380685/commits/00594b6f98c0b24bb641bc9115451ef1db5a8b70
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bakelite/package.nix | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ba/bakelite/package.nix b/pkgs/by-name/ba/bakelite/package.nix
index 7eb87f2b5a33..ab9e57dcd74b 100644
--- a/pkgs/by-name/ba/bakelite/package.nix
+++ b/pkgs/by-name/ba/bakelite/package.nix
@@ -2,15 +2,16 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  unstableGitUpdater,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "bakelite";
-  version = "unstable-2023-03-30";
+  version = "0.4.2-unstable-2023-05-30";
 
   src = fetchFromGitHub {
     owner = "richfelker";
-    repo = pname;
+    repo = "bakelite";
     rev = "65d69e88e0972d1493ebbd9bf9d1bfde36272636";
     hash = "sha256-OjBw9aYD2h7BWYgQzZp03hGCyQcRgmm2AjrcT/QrQAo=";
   };
@@ -27,13 +28,19 @@ stdenv.mkDerivation rec {
     cp bakelite $out/bin
   '';
 
-  meta = with lib; {
+  passthru = {
+    updateScript = unstableGitUpdater {
+      tagPrefix = "v";
+    };
+  };
+
+  meta = {
     homepage = "https://github.com/richfelker/bakelite";
     description = "Incremental backup with strong cryptographic confidentality";
     mainProgram = "bakelite";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ mvs ];
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ mvs ];
     # no support for Darwin (yet: https://github.com/richfelker/bakelite/pull/5)
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 }
