From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] haskell.packages.ghc912.xml-conduit: fix test suite with GHC 9.12
Date: Sun, 01 Jun 2025 21:37:36 +0000
Message-ID: <413046.patch.272b8f93b781@nixpkgs.nixlore.dev>
In-Reply-To: <413046@nixpkgs.nixlore.dev>
References: <413046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413046/commits/272b8f93b781254cac1f33f50f4d5b9c798355e4
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index fb5d3d8f494b..1aa2a97dd095 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -703,6 +703,14 @@ self: super:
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
