From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samplebrain: fix build
Date: Thu, 01 May 2025 23:37:00 +0000
Message-ID: <403490.patch.ae1635203d47@nixpkgs.nixlore.dev>
In-Reply-To: <403490@nixpkgs.nixlore.dev>
References: <403490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403490/commits/ae1635203d475f73fa8592967ec28a64b5e4d1ec
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/samplebrain/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/audio/samplebrain/default.nix b/pkgs/applications/audio/samplebrain/default.nix
index 253aa2b34352..07daf0300c67 100644
--- a/pkgs/applications/audio/samplebrain/default.nix
+++ b/pkgs/applications/audio/samplebrain/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  fetchpatch,
   fftw,
   liblo,
   libsndfile,
@@ -23,6 +24,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-/pMHmwly5Dar7w/ZawvR3cWQHw385GQv/Wsl1E2w5p4=";
   };
 
+  patches = [
+    # Fixes build with recent liblo, see https://gitlab.com/then-try-this/samplebrain/-/merge_requests/16
+    (fetchpatch {
+      url = "https://gitlab.com/then-try-this/samplebrain/-/commit/032fd7c03931d1ca2d5c3d5e29901569aa2b2a86.patch";
+      hash = "sha256-aaZJh/vx8fOqrJTuFzQ9+1mXvDQQXLy1k/2SwkMkVk4=";
+    })
+  ];
+
   nativeBuildInputs = [
     qmake
     wrapQtAppsHook
