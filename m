From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] n98-magerun2: move to by-name
Date: Sun, 11 Aug 2024 13:57:02 +0000
Message-ID: <333912.patch.fe9516bce150@nixpkgs.nixlore.dev>
In-Reply-To: <333912@nixpkgs.nixlore.dev>
References: <333912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333912/commits/fe9516bce150bfdef2e664ce923fdf48b1f5be77
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n9/n98-magerun2/package.nix      | 28 +++++++++++++++++++
 .../tools/misc/n98-magerun2/default.nix       | 28 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 28 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/by-name/n9/n98-magerun2/package.nix
 delete mode 100644 pkgs/development/tools/misc/n98-magerun2/default.nix

diff --git a/pkgs/by-name/n9/n98-magerun2/package.nix b/pkgs/by-name/n9/n98-magerun2/package.nix
new file mode 100644
index 000000000000..a11c15d20453
--- /dev/null
+++ b/pkgs/by-name/n9/n98-magerun2/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  php,
+}:
+
+php.buildComposerProject (finalAttrs: {
+  pname = "n98-magerun2";
+  version = "7.4.0";
+
+  src = fetchFromGitHub {
+    owner = "netz98";
+    repo = "n98-magerun2";
+    rev = finalAttrs.version;
+    hash = "sha256-OPvyZ0r7Zt4PC+rmRtBm9EkbaE4PeovnUHrhzXUqT8E=";
+  };
+
+  vendorHash = "sha256-HSkcYbDQPK1ByG8Euq9YqzK0jqjKrWO+0R4ungFDOIY=";
+
+  meta = {
+    changelog = "https://magerun.net/category/magerun/";
+    description = "Swiss army knife for Magento2 developers";
+    homepage = "https://magerun.net/";
+    license = lib.licenses.mit;
+    mainProgram = "n98-magerun2";
+    maintainers = lib.teams.php.members;
+  };
+})
diff --git a/pkgs/development/tools/misc/n98-magerun2/default.nix b/pkgs/development/tools/misc/n98-magerun2/default.nix
deleted file mode 100644
index a11c15d20453..000000000000
--- a/pkgs/development/tools/misc/n98-magerun2/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  php,
-}:
-
-php.buildComposerProject (finalAttrs: {
-  pname = "n98-magerun2";
-  version = "7.4.0";
-
-  src = fetchFromGitHub {
-    owner = "netz98";
-    repo = "n98-magerun2";
-    rev = finalAttrs.version;
-    hash = "sha256-OPvyZ0r7Zt4PC+rmRtBm9EkbaE4PeovnUHrhzXUqT8E=";
-  };
-
-  vendorHash = "sha256-HSkcYbDQPK1ByG8Euq9YqzK0jqjKrWO+0R4ungFDOIY=";
-
-  meta = {
-    changelog = "https://magerun.net/category/magerun/";
-    description = "Swiss army knife for Magento2 developers";
-    homepage = "https://magerun.net/";
-    license = lib.licenses.mit;
-    mainProgram = "n98-magerun2";
-    maintainers = lib.teams.php.members;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f22aaf47e6f..bcc6dbb733e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -705,8 +705,6 @@ with pkgs;
 
   n98-magerun = callPackage ../development/tools/misc/n98-magerun { };
 
-  n98-magerun2 = callPackage ../development/tools/misc/n98-magerun2 { };
-
   prisma-engines = callPackage ../development/tools/database/prisma-engines {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
