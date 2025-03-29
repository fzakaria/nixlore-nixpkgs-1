From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/54] srt: backport patch for CMake 4
Date: Sat, 29 Mar 2025 22:09:13 +0000
Message-ID: <394444.patch.3aea3ebccbe0@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444/commits/3aea3ebccbe0d307df0f7325d40678fe1e3bf35b
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srt/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sr/srt/package.nix b/pkgs/by-name/sr/srt/package.nix
index d18eb371675b..f406fa154543 100644
--- a/pkgs/by-name/sr/srt/package.nix
+++ b/pkgs/by-name/sr/srt/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   openssl,
   windows,
@@ -27,7 +28,15 @@ stdenv.mkDerivation rec {
     windows.pthreads
   ];
 
-  patches = lib.optionals stdenv.hostPlatform.isMinGW [
+  patches = [
+    # Fix the build with CMake 4.
+    (fetchpatch {
+      name = "srt-fix-cmake-4.patch";
+      url = "https://github.com/Haivision/srt/commit/0def1b1a1094fc57752f241250e9a1aed71bbffd.patch";
+      hash = "sha256-dnBGNut+I9trkQzr81Wo36O2Pt7d2gsjA1buJBegPMM=";
+    })
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isMinGW [
     ./no-msvc-compat-headers.patch
   ];
 
