From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] tezos-rust-libs: bump llvm
Date: Thu, 13 Feb 2025 22:05:22 +0000
Message-ID: <381874.patch.bdd4e9d74045@nixpkgs.nixlore.dev>
In-Reply-To: <381874@nixpkgs.nixlore.dev>
References: <381874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381874/commits/bdd4e9d74045d35226e6b8efd02fd37a96595a80
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tezos-rust-libs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/tezos-rust-libs/package.nix b/pkgs/by-name/te/tezos-rust-libs/package.nix
index 2bbed03999a3..03e10ca9ed6b 100644
--- a/pkgs/by-name/te/tezos-rust-libs/package.nix
+++ b/pkgs/by-name/te/tezos-rust-libs/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitLab,
   stdenv,
-  llvmPackages_12,
+  llvmPackages,
   cargo,
   libiconv,
 }:
@@ -18,10 +18,10 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    llvmPackages_12.llvm
+    llvmPackages.llvm
     cargo
   ];
-  propagatedBuildInputs = [ llvmPackages_12.libllvm ];
+  propagatedBuildInputs = [ llvmPackages.libllvm ];
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
   buildPhase = ''
