From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] build-support/php: enable support for `dontCheckForBrokenSymlinks` set to `true` by default
Date: Mon, 24 Mar 2025 14:25:18 +0000
Message-ID: <392722.patch.cdcd9fc8da6d@nixpkgs.nixlore.dev>
In-Reply-To: <392722@nixpkgs.nixlore.dev>
References: <392722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392722/commits/cdcd9fc8da6d2c9f4d658ba1dabc7b200f442ca6
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 64b246657df86cde5a8ff8f713fbd3721cb6b598)
---
 .../php/builders/v2/build-composer-project.nix             | 3 +++
 .../php/builders/v2/build-composer-vendor.nix              | 7 ++++++-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/php/builders/v2/build-composer-project.nix b/pkgs/build-support/php/builders/v2/build-composer-project.nix
index 8ba512866fda..dfa855691f91 100644
--- a/pkgs/build-support/php/builders/v2/build-composer-project.nix
+++ b/pkgs/build-support/php/builders/v2/build-composer-project.nix
@@ -23,6 +23,7 @@ let
       patches ? [ ],
       doCheck ? true,
       doInstallCheck ? true,
+      dontCheckForBrokenSymlinks ? true,
       passthru ? { },
       meta ? { },
       ...
@@ -33,6 +34,7 @@ let
         strictDeps
         doCheck
         doInstallCheck
+        dontCheckForBrokenSymlinks
         ;
 
       nativeBuildInputs = nativeBuildInputs ++ [
@@ -95,6 +97,7 @@ let
             composerNoPlugins
             composerNoScripts
             composerStrictValidation
+            dontCheckForBrokenSymlinks
             ;
         });
 
diff --git a/pkgs/build-support/php/builders/v2/build-composer-vendor.nix b/pkgs/build-support/php/builders/v2/build-composer-vendor.nix
index 2bbc1311e656..6aac194e23b0 100644
--- a/pkgs/build-support/php/builders/v2/build-composer-vendor.nix
+++ b/pkgs/build-support/php/builders/v2/build-composer-vendor.nix
@@ -22,6 +22,7 @@ let
       strictDeps ? true,
       doCheck ? true,
       doInstallCheck ? false,
+      dontCheckForBrokenSymlinks ? true,
       ...
     }@args:
     assert (lib.assertMsg (args ? pname) "mkComposerVendor expects pname argument.");
@@ -33,7 +34,11 @@ let
       # See https://github.com/NixOS/nix/issues/6660
       inherit dontPatchShebangs;
 
-      inherit buildInputs strictDeps doCheck;
+      inherit
+        buildInputs
+        strictDeps
+        doCheck
+        ;
 
       nativeBuildInputs = nativeBuildInputs ++ [
         composer
