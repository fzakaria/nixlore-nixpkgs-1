From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kexec-tools: Enable zstd support
Date: Tue, 15 Apr 2025 02:24:11 +0000
Message-ID: <398743.patch.730a21f81317@nixpkgs.nixlore.dev>
In-Reply-To: <398743@nixpkgs.nixlore.dev>
References: <398743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398743/commits/730a21f8131713701c4fa0418d60cdfa2204aa43
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/ke/kexec-tools/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ke/kexec-tools/package.nix b/pkgs/by-name/ke/kexec-tools/package.nix
index 3b39c3d2cbe4..a4b8a950b1d5 100644
--- a/pkgs/by-name/ke/kexec-tools/package.nix
+++ b/pkgs/by-name/ke/kexec-tools/package.nix
@@ -7,6 +7,7 @@
   nixosTests,
   gitUpdater,
   zlib,
+  zstd,
 }:
 
 stdenv.mkDerivation rec {
@@ -44,7 +45,10 @@ stdenv.mkDerivation rec {
   ];
   configureFlags = [ "BUILD_CC=${buildPackages.stdenv.cc.targetPrefix}cc" ];
   depsBuildBuild = [ buildPackages.stdenv.cc ];
-  buildInputs = [ zlib ];
+  buildInputs = [
+    zlib
+    zstd
+  ];
 
   enableParallelBuilding = true;
 
