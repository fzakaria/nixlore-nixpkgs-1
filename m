From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] haskellPackages.csound-expression: unbreak on recent GHC
Date: Tue, 28 Nov 2023 18:08:04 +0000
Message-ID: <270705.patch.90a4a1d26521@nixpkgs.nixlore.dev>
In-Reply-To: <270705@nixpkgs.nixlore.dev>
References: <270705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270705/commits/90a4a1d26521cb317744233d2e6f2112754c68f2
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 20ac9ef841af..7a121ac82b01 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -936,6 +936,13 @@ self: super: {
       ];
     }) super.csound-expression-dynamic;
 
+  csound-expression =
+    assert super.csound-expression.version == "5.4.3";
+    overrideCabal (drv: {
+      src = csound_src_git + "/csound-expression";
+      editedCabalFile = null;
+    }) super.csound-expression;
+
   # Make elisp files available at a location where people expect it.
   hindent = (overrideCabal (drv: {
     # We cannot easily byte-compile these files, unfortunately, because they
