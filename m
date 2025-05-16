From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newlib: Apply patch to fix targeting MIPS
Date: Fri, 16 May 2025 21:22:27 +0000
Message-ID: <407734.patch.5e7c987609aa@nixpkgs.nixlore.dev>
In-Reply-To: <407734@nixpkgs.nixlore.dev>
References: <407734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407734/commits/5e7c987609aac42c805c10856b4fcbc11f2c43a1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fc85657b10bb9647c4f25407c9198d9ae464f4cc)
---
 pkgs/development/misc/newlib/default.nix | 24 ++++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/misc/newlib/default.nix b/pkgs/development/misc/newlib/default.nix
index 25eacc38f009..50d41e21e31c 100644
--- a/pkgs/development/misc/newlib/default.nix
+++ b/pkgs/development/misc/newlib/default.nix
@@ -20,14 +20,22 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-M/EmBeAFSWWZbCXBOCs+RjsK+ReZAB9buMBjDy7IyFI=";
   };
 
-  patches = lib.optionals nanoizeNewlib [
-    # https://bugs.gentoo.org/723756
-    (fetchpatch {
-      name = "newlib-3.3.0-no-nano-cxx.patch";
-      url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/sys-libs/newlib/files/newlib-3.3.0-no-nano-cxx.patch?id=9ee5a1cd6f8da6d084b93b3dbd2e8022a147cfbf";
-      sha256 = "sha256-S3mf7vwrzSMWZIGE+d61UDH+/SK/ao1hTPee1sElgco=";
-    })
-  ];
+  patches =
+    [
+      (fetchpatch {
+        name = "0001-newlib-Fix-mips-libgloss-support.patch";
+        url = "https://sourceware.org/git/?p=newlib-cygwin.git;a=patch;h=8a8fb570d7c5310a03a34b3dd6f9f8bb35ee9f40";
+        hash = "sha256-hWS/X0jf/ZFXIR39NvNDVhkR8F81k9UWpsqDhZFxO5o=";
+      })
+    ]
+    ++ lib.optionals nanoizeNewlib [
+      # https://bugs.gentoo.org/723756
+      (fetchpatch {
+        name = "newlib-3.3.0-no-nano-cxx.patch";
+        url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/sys-libs/newlib/files/newlib-3.3.0-no-nano-cxx.patch?id=9ee5a1cd6f8da6d084b93b3dbd2e8022a147cfbf";
+        sha256 = "sha256-S3mf7vwrzSMWZIGE+d61UDH+/SK/ao1hTPee1sElgco=";
+      })
+    ];
 
   depsBuildBuild = [
     buildPackages.stdenv.cc
