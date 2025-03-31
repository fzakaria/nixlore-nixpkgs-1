From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.libunwind: use final attrs instead of rec
Date: Mon, 31 Mar 2025 02:58:38 +0000
Message-ID: <394778.patch.143fd7e7d910@nixpkgs.nixlore.dev>
In-Reply-To: <394778@nixpkgs.nixlore.dev>
References: <394778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394778/commits/143fd7e7d910df2135a5c12d984d5d7be708329a
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/llvm/common/libunwind/default.nix           | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
index 98ed73edac5b..d687d63c010f 100644
--- a/pkgs/development/compilers/llvm/common/libunwind/default.nix
+++ b/pkgs/development/compilers/llvm/common/libunwind/default.nix
@@ -74,13 +74,17 @@ let
     '';
 in
 stdenv.mkDerivation (
-  rec {
+  finalAttrs:
+  {
     inherit pname version patches;
 
     src = src';
 
     sourceRoot =
-      if lib.versionAtLeast release_version "15" then "${src.name}/runtimes" else "${src.name}/${pname}";
+      if lib.versionAtLeast release_version "15" then
+        "${finalAttrs.src.name}/runtimes"
+      else
+        "${finalAttrs.src.name}/${finalAttrs.pname}";
 
     outputs = [
       "out"
