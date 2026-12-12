From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] simbaplusplus: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 11:10:37 +0000
Message-ID: <601253.patch.6ad266b3524f@nixpkgs.nixlore.dev>
In-Reply-To: <601253@nixpkgs.nixlore.dev>
References: <601253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601253/commits/6ad266b3524f927ff75c9ae37680b9ea24f0b2c4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simbaplusplus/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/simbaplusplus/package.nix b/pkgs/by-name/si/simbaplusplus/package.nix
index 2df3e9ebda3d..c1ea0338a0b7 100644
--- a/pkgs/by-name/si/simbaplusplus/package.nix
+++ b/pkgs/by-name/si/simbaplusplus/package.nix
@@ -28,6 +28,9 @@ stdenv.mkDerivation (finalAttrs: {
   # llvm-config --cxxflags exports -fno-exceptions, but z3's C++ headers require exception support.
   env.NIX_CFLAGS_COMPILE = "-fexceptions";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
   ];
@@ -37,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     z3
   ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     python3
   ];
 
