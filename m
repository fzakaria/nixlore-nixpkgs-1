From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gammaray: fix build for qt 6.9
Date: Fri, 09 May 2025 12:38:44 +0000
Message-ID: <405558.patch.5acfeab10f43@nixpkgs.nixlore.dev>
In-Reply-To: <405558@nixpkgs.nixlore.dev>
References: <405558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405558/commits/5acfeab10f43c6eca4dee4e92a1df33ae4e27c7d
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/gammaray/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/tools/gammaray/default.nix b/pkgs/development/tools/gammaray/default.nix
index a00ddf3cb699..c499416a7766 100644
--- a/pkgs/development/tools/gammaray/default.nix
+++ b/pkgs/development/tools/gammaray/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   pkg-config,
   qttools,
@@ -32,6 +33,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-mJw9yckbkFVYZlcakai/hH/gAD0xOQir5JqGMNnB/dE=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-build-for-Qt-6_9.patch";
+      url = "https://github.com/KDAB/GammaRay/commit/750195c8172bc7c2e805cbf28d3993d65c17b5a0.patch";
+      hash = "sha256-HQLOOkNmrGMoBDAK5am/NePnAF3Jsa5F0WyUjaJ2tYw=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
