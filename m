From: "ArchercatNEO" <tururu.pompella@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] carla: use pyliblo3
Date: Mon, 07 Jul 2025 17:11:34 +0000
Message-ID: <423263.patch.5af77115eb39@nixpkgs.nixlore.dev>
In-Reply-To: <423263@nixpkgs.nixlore.dev>
References: <423263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423263/commits/5af77115eb395c81be779f6f7b0b9959fb8a04c1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0702aae2176088e419752fe618553bf5332474e7)
---
 pkgs/applications/audio/carla/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
index 7748d68206e7..eec155591d35 100644
--- a/pkgs/applications/audio/carla/default.nix
+++ b/pkgs/applications/audio/carla/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   alsa-lib,
   file,
   fluidsynth,
@@ -36,6 +37,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-FM/6TtNhDml1V9C5VisjLcZ3CzXsuwCZrsoz4yP3kI8=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      # https://github.com/falkTX/Carla/pull/1933
+      name = "prefer-pyliblo3-over-pyliblo.patch";
+      url = "https://github.com/falkTX/Carla/commit/a81a2a545d2529233a6e0faa776fbd2d851442fb.patch?full_index=1";
+      hash = "sha256-CHK3Aq/W9PdfMGsJunLN/WAxOmWJHc0jr/3TdEaIcMM=";
+    })
+  ];
+
   nativeBuildInputs = [
     python3Packages.wrapPython
     pkg-config
@@ -47,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     with python3Packages;
     [
       rdflib
-      pyliblo
+      pyliblo3
     ]
     ++ lib.optional withFrontend pyqt5;
 
