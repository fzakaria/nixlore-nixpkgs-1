From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] gitit: patch for Stackage LTS 22
Date: Sun, 04 Feb 2024 15:02:34 +0000
Message-ID: <286305.patch.3cab1ed4499a@nixpkgs.nixlore.dev>
In-Reply-To: <286305@nixpkgs.nixlore.dev>
References: <286305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286305/commits/3cab1ed4499aa12a008fef15395ff23b11ce5c4c
X-GitHub-Login: danielrolls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 97883648b30a..e134a988a5a7 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -173,6 +173,15 @@ self: super: {
     })
   ] super.aeson);
 
+  # Lifts bounds on hoauth2, skylighting, and json adds compat with mtl >= 2.3
+  gitit = appendPatches [
+    (pkgs.fetchpatch {
+      name = "gitit-stackage-lts-22.patch";
+      url = "https://github.com/jgm/gitit/commit/c3ce1ab513d07e9b29e9f4ec8244903441a03fca.patch";
+      sha256 = "1573ysf1qdhgsn0lh46cvwlcvyx4r2aay7g8c5cfgnadxd9b1j41";
+    })
+  ] super.gitit;
+
   # 2023-06-28: Test error: https://hydra.nixos.org/build/225565149
   orbits = dontCheck super.orbits;
 
