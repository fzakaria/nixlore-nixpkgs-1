From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] haskellPackages.csound-expression-typed: unbreak
Date: Tue, 28 Nov 2023 18:08:06 +0000
Message-ID: <270705.patch.98426afa7231@nixpkgs.nixlore.dev>
In-Reply-To: <270705@nixpkgs.nixlore.dev>
References: <270705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270705/commits/98426afa72315eff6c46dc998a764e8d56e3694b
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index b610cf1ab77f..c67f33c89114 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -924,6 +924,15 @@ self: super: {
     '';
   }) super.structured-haskell-mode;
 
+  # Compilation on recent GHC is fixed on git, but not yet on hackage
+  # https://github.com/spell-music/csound-expression/pull/68
+  csound-expression-typed =
+    assert super.csound-expression-typed.version == "0.2.7";
+    overrideCabal (drv: {
+      src = csound_src_git + "/csound-expression-typed";
+      editedCabalFile = null;
+    }) super.csound-expression-typed;
+
   csound-expression-dynamic =
     assert super.csound-expression-dynamic.version == "0.3.9";
     overrideCabal (drv: {
