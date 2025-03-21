From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] snac2: use `versionCheckHook`
Date: Fri, 21 Mar 2025 08:19:41 +0000
Message-ID: <391755.patch.b342cbe2cad3@nixpkgs.nixlore.dev>
In-Reply-To: <391755@nixpkgs.nixlore.dev>
References: <391755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391755/commits/b342cbe2cad329a8923e161dceb7f54db83332f6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snac2/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sn/snac2/package.nix b/pkgs/by-name/sn/snac2/package.nix
index 35c5559353e4..7bb4dc435519 100644
--- a/pkgs/by-name/sn/snac2/package.nix
+++ b/pkgs/by-name/sn/snac2/package.nix
@@ -5,8 +5,7 @@
   curl,
   openssl,
   nix-update-script,
-  testers,
-  snac2,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -35,11 +34,11 @@ stdenv.mkDerivation (finalAttrs: {
     ]
   );
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/snac";
+  doInstallCheck = true;
+
   passthru = {
-    tests.version = testers.testVersion {
-      package = snac2;
-      command = "${finalAttrs.meta.mainProgram} || true";
-    };
     updateScript = nix-update-script { };
   };
 
