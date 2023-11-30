From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.csound-expression-opcodes: unbreak
Date: Thu, 30 Nov 2023 08:42:11 +0000
Message-ID: <271151.patch.d79742b6ce52@nixpkgs.nixlore.dev>
In-Reply-To: <271151@nixpkgs.nixlore.dev>
References: <271151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271151/commits/d79742b6ce52440f8d2c022890e227716d1c3b4f
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix         | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 61c2e51b7939..981079416817 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -930,6 +930,18 @@ self: super: {
     doCheck = false; # https://github.com/chrisdone/hindent/issues/299
   }) super.hindent);
 
+  csound-expression-opcodes =
+    assert super.csound-expression-opcodes.version == "0.0.5.1";
+    overrideCabal (drv: {
+      src = (pkgs.fetchFromGitHub {
+        owner = "spell-music";
+        repo = "csound-expression";
+        rev = "345df2c91c9831dd895f58951990165598504814";
+        hash = "sha256-6qPiKsZwZpqB2kmckKDKyQPTcWPIaVwi+EYs74tRod0=";
+      }) + "/csound-expression-opcodes";
+      editedCabalFile = null;
+    }) super.csound-expression-opcodes;
+
   # https://github.com/basvandijk/concurrent-extra/issues/12
   concurrent-extra = dontCheck super.concurrent-extra;
 
