From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.lldb: use final attrs instead of rec
Date: Mon, 31 Mar 2025 04:07:52 +0000
Message-ID: <394788.patch.3789dc087fdd@nixpkgs.nixlore.dev>
In-Reply-To: <394788@nixpkgs.nixlore.dev>
References: <394788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394788/commits/3789dc087fdd6761311510f015a4d7b0859b364b
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/lldb.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/lldb.nix b/pkgs/development/compilers/llvm/common/lldb.nix
index 7b436d7aa1df..6c43cc88df18 100644
--- a/pkgs/development/compilers/llvm/common/lldb.nix
+++ b/pkgs/development/compilers/llvm/common/lldb.nix
@@ -58,7 +58,8 @@ let
 in
 
 stdenv.mkDerivation (
-  rec {
+  finalAttrs:
+  {
     passthru.monorepoSrc = monorepoSrc;
     pname = "lldb";
     inherit version;
@@ -73,7 +74,7 @@ stdenv.mkDerivation (
       "dev"
     ];
 
-    sourceRoot = lib.optional (lib.versionAtLeast release_version "13") "${src.name}/${pname}";
+    sourceRoot = lib.optional (lib.versionAtLeast release_version "13") "${finalAttrs.src.name}/${finalAttrs.pname}";
 
     patches =
       let
