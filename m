From: "TQ Hirsch" <thequux@thequux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edk2: Fix cross compiling
Date: Wed, 08 Nov 2023 11:27:02 +0000
Message-ID: <266247.patch.328bc1a9a442@nixpkgs.nixlore.dev>
In-Reply-To: <266247@nixpkgs.nixlore.dev>
References: <266247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266247/commits/328bc1a9a442ad654990bc809db4aaebe04e3ddd
X-GitHub-Login: thequux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/edk2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
index d34ae7b8143e..9896712274eb 100644
--- a/pkgs/development/compilers/edk2/default.nix
+++ b/pkgs/development/compilers/edk2/default.nix
@@ -61,6 +61,7 @@ edk2 = stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pythonEnv ];
   depsBuildBuild = [ buildPackages.stdenv.cc buildPackages.util-linux buildPackages.bash ];
+  buildInputs = [ libuuid ];
   strictDeps = true;
 
   # trick taken from https://src.fedoraproject.org/rpms/edk2/blob/08f2354cd280b4ce5a7888aa85cf520e042955c3/f/edk2.spec#_319
