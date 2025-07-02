From: "Sebastian Kowalak" <skowalak@phoenixcontact-sb.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wallabag: new patch, add skowalak as maintainer
Date: Wed, 02 Jul 2025 14:37:34 +0000
Message-ID: <421809.patch.2e139e0ae71c@nixpkgs.nixlore.dev>
In-Reply-To: <421809@nixpkgs.nixlore.dev>
References: <421809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421809/commits/2e139e0ae71ca18f55761dcaa30be39f4916a3c9
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wallabag/package.nix         | 18 ++----
 pkgs/by-name/wa/wallabag/wallabag-data.patch | 26 ---------
 pkgs/by-name/wa/wallabag/wallabag.patch      | 58 ++++++++++++++++++++
 3 files changed, 62 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/wa/wallabag/wallabag-data.patch
 create mode 100644 pkgs/by-name/wa/wallabag/wallabag.patch

diff --git a/pkgs/by-name/wa/wallabag/package.nix b/pkgs/by-name/wa/wallabag/package.nix
index a6c7174f75d3..1b839d457e73 100644
--- a/pkgs/by-name/wa/wallabag/package.nix
+++ b/pkgs/by-name/wa/wallabag/package.nix
@@ -8,16 +8,6 @@
   ...
 }:
 
-# Point the environment variable $WALLABAG_DATA to a data directory
-# that contains the folder `app` which must be a clone of
-# wallabag's configuration files with your customized `parameters.yml`.
-# In practice you need to copy `${pkgs.wallabag}/app` and the
-# customizzed `parameters.yml` to $WALLABAG_DATA.
-# These need to be updated every package upgrade.
-#
-# After a package upgrade, empty the `var/cache` folder or unexpected
-# error will occur.
-
 let
   pname = "wallabag";
   version = "2.6.14";
@@ -32,7 +22,7 @@ stdenvNoCC.mkDerivation {
   };
 
   patches = [
-    ./wallabag-data.patch # exposes $WALLABAG_DATA
+    ./wallabag.patch
   ];
 
   dontBuild = true;
@@ -41,7 +31,7 @@ stdenvNoCC.mkDerivation {
     runHook preInstall
 
     mkdir $out
-    cp -R * $out/
+    cp -rv . $out
 
     runHook postInstall
   '';
@@ -56,14 +46,14 @@ stdenvNoCC.mkDerivation {
   meta = {
     description = "Self-hostable application for saving web pages";
     longDescription = ''
-      wallabag is a self-hostable PHP application allowing you to not
+      Wallabag is a self-hostable PHP application allowing you to not
       miss any content anymore. Click, save and read it when you can.
       It extracts content so that you can read it when you have time.
     '';
     license = lib.licenses.mit;
     homepage = "https://wallabag.org";
     changelog = "https://github.com/wallabag/wallabag/releases/tag/${version}";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ skowalak ];
     inherit (php.meta) platforms;
   };
 }
diff --git a/pkgs/by-name/wa/wallabag/wallabag-data.patch b/pkgs/by-name/wa/wallabag/wallabag-data.patch
deleted file mode 100644
index 4276af58c584..000000000000
--- a/pkgs/by-name/wa/wallabag/wallabag-data.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/app/AppKernel.php b/app/AppKernel.php
-index 61b734e06..d25d1aaa3 100644
---- a/app/AppKernel.php
-+++ b/app/AppKernel.php
-@@ -62,14 +62,19 @@ class AppKernel extends Kernel
-         return $bundles;
-     }
- 
-+    public function getProjectDir()
-+    {
-+        return getenv('WALLABAG_DATA') ?: dirname(__DIR__);
-+    }
-+
-     public function getCacheDir()
-     {
--        return dirname(__DIR__) . '/var/cache/' . $this->getEnvironment();
-+        return $this->getProjectDir() . '/var/cache/' . $this->getEnvironment();
-     }
- 
-     public function getLogDir()
-     {
--        return dirname(__DIR__) . '/var/logs';
-+        return $this->getProjectDir() . '/var/logs';
-     }
- 
-     public function registerContainerConfiguration(LoaderInterface $loader)
diff --git a/pkgs/by-name/wa/wallabag/wallabag.patch b/pkgs/by-name/wa/wallabag/wallabag.patch
new file mode 100644
index 000000000000..91ba33fc786f
--- /dev/null
+++ b/pkgs/by-name/wa/wallabag/wallabag.patch
@@ -0,0 +1,58 @@
+diff --git a/app/AppKernel.php b/app/AppKernel.php
+index 61b734e06..0902c20fc 100644
+--- a/app/AppKernel.php
++++ b/app/AppKernel.php
+@@ -64,12 +64,12 @@ class AppKernel extends Kernel
+ 
+     public function getCacheDir()
+     {
+-        return dirname(__DIR__) . '/var/cache/' . $this->getEnvironment();
++        return getenv('CACHE_DIRECTORY') . '/' . $this->getEnvironment();
+     }
+ 
+     public function getLogDir()
+     {
+-        return dirname(__DIR__) . '/var/logs';
++        return getenv('LOGS_DIRECTORY');
+     }
+ 
+     public function registerContainerConfiguration(LoaderInterface $loader)
+     {
+-        $loader->load($this->getProjectDir() . '/app/config/config_' . $this->getEnvironment() . '.yml');
++
++        $loader->load(dirname(__DIR__) . '/app/config/config_' . $this->getEnvironment() . '.yml');
+diff --git a/app/config/config.yml b/app/config/config.yml
+index 7f0a4ca6c..77b5175c8 100644
+--- a/app/config/config.yml
++++ b/app/config/config.yml
+@@ -1,5 +1,7 @@
+ imports:
+-    - { resource: parameters.yml }
++    # Unfortunately, we cannot use %env(string:CONFIGURATION_DIRECTORY)%. Hardcoding the path for simplicity.
++    # https://symfony.com/doc/current/service_container/import.html#importing-configuration-with-imports
++    - { resource: '/etc/wallabag/parameters.yml' }
+     - { resource: security.yml }
+     - { resource: services.yml }
+     - { resource: wallabag.yml }
+@@ -28,7 +30,7 @@ framework:
+     session:
+         # handler_id set to null will use default session handler from php.ini
+         handler_id: session.handler.native_file
+-        save_path: "%kernel.project_dir%/var/sessions/%kernel.environment%"
++        save_path: "%env(string:CACHE_DIRECTORY)%/sessions/%kernel.environment%"
+         cookie_secure: auto
+     fragments: ~
+     http_method_override: true
+diff --git a/app/config/wallabag.yml b/app/config/wallabag.yml
+index bd57d6377..8e1cd0970 100644
+--- a/app/config/wallabag.yml
++++ b/app/config/wallabag.yml
+@@ -35,7 +35,7 @@ wallabag_core:
+     fetching_error_message: |
+         wallabag can't retrieve contents for this article. Please <a href="https://doc.wallabag.org/en/user/errors_during_fetching.html#how-can-i-help-to-fix-that">troubleshoot this issue</a>.
+     api_limit_mass_actions: 10
+-    encryption_key_path: "%kernel.project_dir%/data/site-credentials-secret-key.txt"
++    encryption_key_path: "%env(string:STATE_DIRECTORY)%/site-credentials-secret-key.txt"
+     default_internal_settings:
+         -
+             name: share_public
