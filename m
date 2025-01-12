From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] edopro: add patch from upstream to fix libgit2 version bump
Date: Sun, 12 Jan 2025 02:03:43 +0000
Message-ID: <373096.patch.c868f57c9a71@nixpkgs.nixlore.dev>
In-Reply-To: <373096@nixpkgs.nixlore.dev>
References: <373096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373096/commits/c868f57c9a71dea5bb905aacff9772622f5c0568
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edopro/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
index adf1c896b0d3..f77e13b18949 100644
--- a/pkgs/by-name/ed/edopro/package.nix
+++ b/pkgs/by-name/ed/edopro/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   fetchzip,
   makeWrapper,
   premake5,
@@ -140,6 +141,14 @@ let
       sqlite
     ];
 
+    patches = [
+      (fetchpatch {
+        name = "libgit2-version.patch";
+        url = "https://github.com/edo9300/edopro/commit/f8ddbfff51231827a8dd1dcfcb2dda85f50a56d9.patch";
+        hash = "sha256-w9VTmWfw6vEyVvsOH+AK9lAbUOV+MagzGQ3Wa5DCS/U=";
+      })
+    ];
+
     # nixpkgs' gcc stack currently appears to not support LTO
     postPatch = ''
       substituteInPlace premake5.lua \
