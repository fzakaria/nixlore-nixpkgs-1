From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "srcOnly: reflink if possible and preserve attributes"
Date: Mon, 27 May 2024 00:09:23 +0000
Message-ID: <314973.patch.d8fb9e38c970@nixpkgs.nixlore.dev>
In-Reply-To: <314973@nixpkgs.nixlore.dev>
References: <314973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314973/commits/d8fb9e38c970228139e723b802075599f5659a0a
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7173eb87b8720da79989bbf1ed1fa72465323778.

Reason for revert: This causes too big a rebuild for master (since GHC
uses srcOnly). This went unnoticed due to a stale ofborg rebuild count.
---
 pkgs/build-support/src-only/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/src-only/default.nix b/pkgs/build-support/src-only/default.nix
index cd8572629cad..2b0db0e267aa 100644
--- a/pkgs/build-support/src-only/default.nix
+++ b/pkgs/build-support/src-only/default.nix
@@ -13,7 +13,7 @@ let
 in
 stdenv.mkDerivation (args // {
   name = "${name}-source";
-  installPhase = "cp -pr --reflink=auto -- . $out";
+  installPhase = "cp -r . $out";
   outputs = [ "out" ];
   separateDebugInfo = false;
   dontUnpack = false;
