From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] haskellPackages.streamly-core: Apply upstream patch to fix build on FreeBSD
Date: Sun, 21 Jul 2024 00:41:19 +0000
Message-ID: <328785.patch.ae4d6326b052@nixpkgs.nixlore.dev>
In-Reply-To: <328785@nixpkgs.nixlore.dev>
References: <328785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328785/commits/ae4d6326b052b65c85062d9e072ca7200e4a46d9
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ffe0b4f30eb8..10e9c1f42eb8 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -572,6 +572,14 @@ self: super: {
   HerbiePlugin = dontCheck super.HerbiePlugin;
   wai-cors = dontCheck super.wai-cors;
 
+  # This fixes the build on FreeBSD. Can be removed when we get a release >0.2.2
+  streamly-core = appendPatch (pkgs.fetchpatch {
+    url = "https://github.com/composewell/streamly/commit/437c6332a19580a1fe085d593f6bb60b3d9608f8.patch";
+    hash = "sha256-z5v3MGLq2ELlTEGxfHcg2igAM2PC7whx6KIv1Uj2ujw=";
+    includes = ["src/*" "streamly-core.cabal"];
+    stripLen = 1;
+  }) (doJailbreak super.streamly-core) ;
+
   # 2024-05-18: Upstream tests against a different pandoc version
   pandoc-crossref = dontCheck super.pandoc-crossref;
 
