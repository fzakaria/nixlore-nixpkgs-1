From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] haskellPackages.{hd5-lite,bindings-libcddb}: disable gcc 14 -Werror
Date: Sun, 22 Dec 2024 12:52:46 +0000
Message-ID: <367364.patch.1f4a0eb85242@nixpkgs.nixlore.dev>
In-Reply-To: <367364@nixpkgs.nixlore.dev>
References: <367364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367364/commits/1f4a0eb852429ce1f1fc9c924dc5eb04f8e74ca1
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit dc09700185c660171b7e9984fd50a4d2543f75d4)
---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 21e6e84c135d..a622528df001 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -251,6 +251,12 @@ self: super: {
   HsSyck = appendConfigureFlags [
     "--ghc-option=-optc=-Wno-error=implicit-function-declaration"
   ] super.HsSyck;
+  bindings-libcddb = appendConfigureFlags [
+    "--ghc-option=-optc=-Wno-error=incompatible-pointer-types"
+  ] super.bindings-libcddb;
+  hdf5-lite = appendConfigureFlags [
+    "--ghc-option=-optc=-Wno-error=implicit-function-declaration"
+  ] super.hdf5-lite;
 
   # There are numerical tests on random data, that may fail occasionally
   lapack = dontCheck super.lapack;
