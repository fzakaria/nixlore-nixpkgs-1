From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpunit: 10.5.0 -> 10.5.1
Date: Wed, 06 Mar 2024 10:17:35 +0000
Message-ID: <293724.patch.558df690b85a@nixpkgs.nixlore.dev>
In-Reply-To: <293724@nixpkgs.nixlore.dev>
References: <293724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293724/commits/558df690b85aeb1c8ada6f165c0ed45f0fd18505
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3994688356e7ea9f6eec912a8e550b67d26f8300)
---
 pkgs/by-name/ph/phpunit/package.nix           | 23 +++++++++++++++++++
 .../tools/misc/phpunit/default.nix            | 23 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 23 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/by-name/ph/phpunit/package.nix
 delete mode 100644 pkgs/development/tools/misc/phpunit/default.nix

diff --git a/pkgs/by-name/ph/phpunit/package.nix b/pkgs/by-name/ph/phpunit/package.nix
new file mode 100644
index 000000000000..e9c87ebbdb32
--- /dev/null
+++ b/pkgs/by-name/ph/phpunit/package.nix
@@ -0,0 +1,23 @@
+{ lib, fetchFromGitHub, php }:
+
+php.buildComposerProject (finalAttrs: {
+  pname = "phpunit";
+  version = "10.5.1";
+
+  src = fetchFromGitHub {
+    owner = "sebastianbergmann";
+    repo = "phpunit";
+    rev = finalAttrs.version;
+    hash = "sha256-uYSVzKLefcBMqfrHaF6pg4gohAeb6LVg8QGaTS8jwfE=";
+  };
+
+  vendorHash = "sha256-uUdgz3ZZ+3nU07pUC1sdkNgU1b1beo3sS/yySUzdZwU=";
+
+  meta = {
+    changelog = "https://github.com/sebastianbergmann/phpunit/blob/${finalAttrs.version}/ChangeLog-${lib.versions.majorMinor finalAttrs.version}.md";
+    description = "PHP Unit Testing framework";
+    homepage = "https://phpunit.de";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.onny ] ++ lib.teams.php.members;
+  };
+})
diff --git a/pkgs/development/tools/misc/phpunit/default.nix b/pkgs/development/tools/misc/phpunit/default.nix
deleted file mode 100644
index 9690e87fc532..000000000000
--- a/pkgs/development/tools/misc/phpunit/default.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{ lib, fetchFromGitHub, php }:
-
-php.buildComposerProject (finalAttrs: {
-  pname = "phpunit";
-  version = "10.5.0";
-
-  src = fetchFromGitHub {
-    owner = "sebastianbergmann";
-    repo = "phpunit";
-    rev = finalAttrs.version;
-    hash = "sha256-CpgYMUJE7c2eRBYkK/vMRdGgzY7Y7K/wMmyUH+Bssjs=";
-  };
-
-  vendorHash = "sha256-uUdgz3ZZ+3nU07pUC1sdkNgU1b1beo3sS/yySUzdZwU=";
-
-  meta = {
-    changelog = "https://github.com/sebastianbergmann/phpunit/blob/${finalAttrs.version}/ChangeLog-${lib.versions.majorMinor finalAttrs.version}.md";
-    description = "PHP Unit Testing framework";
-    homepage = "https://phpunit.de";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.onny ] ++ lib.teams.php.members;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91f2d69b5ab4..e2da2cafbe7f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18336,8 +18336,6 @@ with pkgs;
 
   karma-runner = callPackage ../development/tools/karma-runner { };
 
-  phpunit = callPackage ../development/tools/misc/phpunit { };
-
   teller = callPackage ../development/tools/teller { };
 
   yakut = python3Packages.callPackage ../development/tools/misc/yakut { };
