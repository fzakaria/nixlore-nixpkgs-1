From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] haskellPackages.termbox-bindings-c: disable implicit fun -Werror
Date: Sun, 22 Dec 2024 12:52:47 +0000
Message-ID: <367364.patch.9edd83fa215d@nixpkgs.nixlore.dev>
In-Reply-To: <367364@nixpkgs.nixlore.dev>
References: <367364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367364/commits/9edd83fa215db3f150e45d085a1f454e3776d6dc
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Work around gcc 14 making implicit-function-declaration an error.

(cherry picked from commit fb7fe3b3a819bfebf7db1a873509bcd97d1e38c0)
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index a622528df001..4b570c887b78 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -257,6 +257,9 @@ self: super: {
   hdf5-lite = appendConfigureFlags [
     "--ghc-option=-optc=-Wno-error=implicit-function-declaration"
   ] super.hdf5-lite;
+  termbox-bindings-c = appendConfigureFlags [
+    "--ghc-option=-optc=-Wno-error=implicit-function-declaration"
+  ] super.termbox-bindings-c;
 
   # There are numerical tests on random data, that may fail occasionally
   lapack = dontCheck super.lapack;
