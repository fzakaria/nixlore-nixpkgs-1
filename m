From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib.extendDerivation: derivation -> derivation.path
Date: Mon, 15 Jan 2024 15:57:17 +0000
Message-ID: <281161.patch.57d8b20a9384@nixpkgs.nixlore.dev>
In-Reply-To: <281161@nixpkgs.nixlore.dev>
References: <281161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281161/commits/57d8b20a938465299c08955f832a3011e981b4e7
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 969e62185c0a..03c596be7717 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -251,7 +251,10 @@ rec {
             inherit (drv.${outputName}) type outputName;
             outputSpecified = true;
             # unsafeDiscardOutputDependency: see below
-            derivation = assert condition; drv.${outputName}.derivation or (builtins.unsafeDiscardOutputDependency drv.${outputName}.drvPath);
+            derivation = assert condition; drv.${outputName}.derivation or {
+              # NOTE: keep lean and align with https://github.com/NixOS/nix/issues/9774
+              path = builtins.unsafeDiscardOutputDependency drv.${outputName}.drvPath;
+            };
             drvPath = assert condition; drv.${outputName}.drvPath;
             outPath = assert condition; drv.${outputName}.outPath;
           } //
@@ -283,7 +286,10 @@ rec {
       # - `nix build foo.derivation` does not realise anything, because it only
       #   needs to instantiate a normal `.drv` closure, and that already constitutes
       #   a valid store path.
-      derivation = assert condition; drv.derivation or (builtins.unsafeDiscardOutputDependency drv.drvPath);
+      derivation = assert condition; drv.derivation or {
+        # NOTE: keep lean and align with https://github.com/NixOS/nix/issues/9774
+        path = builtins.unsafeDiscardOutputDependency drv.drvPath;
+      };
       drvPath = assert condition; drv.drvPath;
       outPath = assert condition; drv.outPath;
     };
