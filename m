From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] haskellPackages.lsp-types_2_1_0_0: make build independently
Date: Sun, 05 Jan 2025 01:30:35 +0000
Message-ID: <371032.patch.5672a3bc48d3@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032/commits/5672a3bc48d386e18bd660596651da451de96014
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 9d1b9e93a7f5..6cd62bff35f3 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1456,14 +1456,18 @@ self: super: {
     lsp-types = self.lsp-types_2_1_1_0;
   };
 
-  # 2024-02-28: The Hackage version dhall-lsp-server-1.1.3 requires
-  # lsp-1.4.0.0 which is hard to build with this LTS. However, the latest
-  # git version of dhall-lsp-server works with lsp-2.1.0.0, and only
-  # needs jailbreaking to build successfully.
-  dhall-lsp-server = super.dhall-lsp-server.overrideScope (lself: lsuper: {
-    lsp = doJailbreak lself.lsp_2_1_0_0;  # sorted-list <0.2.2
-    lsp-types = doJailbreak lself.lsp-types_2_1_1_0;  # lens <5.3
-  });
+  # Needs matching lsp-types;
+  # Lift bound on sorted-list <0.2.2
+  lsp_2_1_0_0 = doDistribute (doJailbreak (super.lsp_2_1_0_0.override {
+    lsp-types = self.lsp-types_2_1_1_0;
+  }));
+  # Lift bound on lens <5.3
+  lsp-types_2_1_1_0 = doDistribute (doJailbreak super.lsp-types_2_1_1_0);
+
+  # 2025-03-03: dhall-lsp-server-1.1.4 requires lsp-2.1.0.0
+  dhall-lsp-server = super.dhall-lsp-server.override {
+    lsp = self.lsp_2_1_0_0;
+  };
 
   ghcjs-dom-hello = appendPatches [
     (fetchpatch {
