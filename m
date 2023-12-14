From: "SaltyKitkat" <56984513+SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] llvm_15: add zstd support
Date: Thu, 14 Dec 2023 07:22:29 +0000
Message-ID: <274166.patch.7e0e77db83b0@nixpkgs.nixlore.dev>
In-Reply-To: <274166@nixpkgs.nixlore.dev>
References: <274166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274166/commits/7e0e77db83b0aa588fe3a86a34eb6b64ad2c6c6e
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/15/llvm/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/15/llvm/default.nix b/pkgs/development/compilers/llvm/15/llvm/default.nix
index 7742fc0a186c..7ea86c29cfd1 100644
--- a/pkgs/development/compilers/llvm/15/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/15/llvm/default.nix
@@ -17,6 +17,7 @@
 , version
 , release_version
 , zlib
+, enableZstd ? true, zstd
 , which
 , sysctl
 , buildLlvmTools
@@ -93,7 +94,8 @@ in stdenv.mkDerivation (rec {
   buildInputs = [ libxml2 libffi ]
     ++ optional enablePFM libpfm; # exegesis
 
-  propagatedBuildInputs = [ ncurses zlib ];
+  propagatedBuildInputs = [ ncurses zlib ]
+    ++ optional enableZstd zstd;
 
   nativeCheckInputs = [
     which
@@ -396,6 +398,8 @@ in stdenv.mkDerivation (rec {
 
   # For the update script:
   passthru.monorepoSrc = monorepoSrc;
+  # For the zstd feature tests:
+  passthru.enableZstd = enableZstd;
 
   requiredSystemFeatures = [ "big-parallel" ];
   meta = llvm_meta // {
