From: "SaltyKitkat" <56984513+SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] llvm_16: add zstd support
Date: Thu, 14 Dec 2023 07:22:28 +0000
Message-ID: <274166.patch.d4fc290da585@nixpkgs.nixlore.dev>
In-Reply-To: <274166@nixpkgs.nixlore.dev>
References: <274166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274166/commits/d4fc290da585767da7bfc719bebd3692cc40d801
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/16/llvm/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/16/llvm/default.nix b/pkgs/development/compilers/llvm/16/llvm/default.nix
index 8e676f5ad46d..46cbfee4da56 100644
--- a/pkgs/development/compilers/llvm/16/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/16/llvm/default.nix
@@ -18,6 +18,7 @@
 , version
 , release_version
 , zlib
+, enableZstd ? true, zstd
 , which
 , sysctl
 , buildLlvmTools
@@ -96,7 +97,8 @@ in
   buildInputs = [ libxml2 libffi ]
     ++ optional enablePFM libpfm; # exegesis
 
-  propagatedBuildInputs = [ ncurses zlib ];
+  propagatedBuildInputs = [ ncurses zlib ]
+    ++ optional enableZstd zstd;
 
   nativeCheckInputs = [
     which
@@ -384,6 +386,8 @@ in
 
   # For the update script:
   passthru.monorepoSrc = monorepoSrc;
+  # For the zstd feature tests:
+  passthru.enableZstd = enableZstd;
 
   requiredSystemFeatures = [ "big-parallel" ];
   meta = llvm_meta // {
