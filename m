From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskell.packages.ghc912.xml-conduit: fix test suite with GHC 9.12
Date: Sat, 10 May 2025 23:04:49 +0000
Message-ID: <406003.patch.3de040d3705c@nixpkgs.nixlore.dev>
In-Reply-To: <406003@nixpkgs.nixlore.dev>
References: <406003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406003/commits/3de040d3705c74299e7a0e67b970eff5c8bc2270
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 72716e9da8cf..897c9e493288 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -694,6 +694,14 @@ self: super:
   # https://github.com/alphaHeavy/lzma-conduit/issues/23
   lzma-conduit = doJailbreak super.lzma-conduit;
 
+  # doctest suite needs adjustment with GHC 9.12
+  xml-conduit = appendPatch (pkgs.fetchpatch {
+    name = "xml-conduit-ghc-9.12.patch";
+    url = "https://github.com/snoyberg/xml/commit/73ce67029c61decaa6525536377a15581325fd9e.patch";
+    sha256 = "1gvdhwz7f6rw28xqm82h1kx2kwbdvigipfcb0y66520lvd544sm6";
+    stripLen = 1;
+  }) super.xml-conduit;
+
   # 2020-06-05: HACK: does not pass own build suite - `dontCheck`
   # 2024-01-15: too strict bound on free < 5.2
   hnix = doJailbreak (
