From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grocy: 4.3.0 -> 4.4.2
Date: Tue, 04 Mar 2025 13:50:08 +0000
Message-ID: <387015.patch.5f58a817318b@nixpkgs.nixlore.dev>
In-Reply-To: <387015@nixpkgs.nixlore.dev>
References: <387015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387015/commits/5f58a817318b4a6900f936ee910c58a5015312c4
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-Define-configs-with-env-vars.patch   | 58 +++++++++++--------
 ...-config-file-as-it-s-stored-in-etc-g.patch | 11 ++--
 pkgs/by-name/gr/grocy/package.nix             |  8 +--
 3 files changed, 44 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/gr/grocy/0001-Define-configs-with-env-vars.patch b/pkgs/by-name/gr/grocy/0001-Define-configs-with-env-vars.patch
index 75aa54f9c9c2..13efe8613693 100644
--- a/pkgs/by-name/gr/grocy/0001-Define-configs-with-env-vars.patch
+++ b/pkgs/by-name/gr/grocy/0001-Define-configs-with-env-vars.patch
@@ -1,17 +1,18 @@
-From 231ee836e357b83cc2fc0a3a977f74839308ec68 Mon Sep 17 00:00:00 2001
-From: Ember Keske <git@n0emis.eu>
-Date: Wed, 2 Aug 2023 06:36:02 +0200
+From b1df18da8735ed8c043e5e63753a6524cce620e1 Mon Sep 17 00:00:00 2001
+From: Chris Moultrie <tebriel@frodux.in>
+Date: Tue, 4 Mar 2025 08:20:58 -0500
 Subject: [PATCH 1/2] Define configs with env vars
 
 ---
- app.php                      | 6 +++---
- services/DatabaseService.php | 2 +-
- services/FilesService.php    | 2 +-
- services/StockService.php    | 2 +-
- 4 files changed, 6 insertions(+), 6 deletions(-)
+ app.php                           | 8 ++++----
+ controllers/BaseApiController.php | 2 +-
+ services/DatabaseService.php      | 2 +-
+ services/FilesService.php         | 2 +-
+ services/StockService.php         | 2 +-
+ 5 files changed, 8 insertions(+), 8 deletions(-)
 
 diff --git a/app.php b/app.php
-index bc5b1b3..26f7687 100644
+index 9cdd14e5..c0b30b6e 100644
 --- a/app.php
 +++ b/app.php
 @@ -12,7 +12,7 @@ use Slim\Views\Blade;
@@ -23,7 +24,16 @@ index bc5b1b3..26f7687 100644
  require_once __DIR__ . '/config-dist.php'; // For not in own config defined values we use the default ones
  require_once __DIR__ . '/helpers/ConfigurationValidator.php';
  
-@@ -64,7 +64,7 @@ $app = AppFactory::create();
+@@ -52,7 +52,7 @@ catch (EInvalidConfig $ex)
+ }
+ 
+ // Create data/viewcache folder if it doesn't exist
+-$viewcachePath = GROCY_DATAPATH . '/viewcache';
++$viewcachePath = getenv('GROCY_CACHE_DIR');
+ if (!file_exists($viewcachePath))
+ {
+ 	mkdir($viewcachePath);
+@@ -85,7 +85,7 @@ $app = AppFactory::create();
  $container = $app->getContainer();
  $container->set('view', function (Container $container)
  {
@@ -32,7 +42,7 @@ index bc5b1b3..26f7687 100644
  });
  
  $container->set('UrlManager', function (Container $container)
-@@ -106,7 +106,7 @@ $errorMiddleware->setDefaultErrorHandler(
+@@ -127,7 +127,7 @@ $errorMiddleware->setDefaultErrorHandler(
  
  $app->add(new CorsMiddleware($app->getResponseFactory()));
  
@@ -42,7 +52,7 @@ index bc5b1b3..26f7687 100644
  ob_clean(); // No response output before here
  $app->run();
 diff --git a/controllers/BaseApiController.php b/controllers/BaseApiController.php
-index 5941e348..e5b02af4 100644
+index 5941e348..9283ba93 100644
 --- a/controllers/BaseApiController.php
 +++ b/controllers/BaseApiController.php
 @@ -162,7 +162,7 @@ class BaseApiController extends BaseController
@@ -55,10 +65,10 @@ index 5941e348..e5b02af4 100644
  			$htmlPurifierConfig->set('Attr.EnableID', true);
  			$htmlPurifierConfig->set('HTML.SafeIframe', true);
 diff --git a/services/DatabaseService.php b/services/DatabaseService.php
-index ba79a73..12a851a 100644
+index c5914e49..c249a3bf 100644
 --- a/services/DatabaseService.php
 +++ b/services/DatabaseService.php
-@@ -137,6 +137,6 @@ class DatabaseService
+@@ -145,6 +145,6 @@ class DatabaseService
  			return GROCY_DATAPATH . '/grocy_' . $dbSuffix . '.db';
  		}
  
@@ -67,7 +77,7 @@ index ba79a73..12a851a 100644
  	}
  }
 diff --git a/services/FilesService.php b/services/FilesService.php
-index 7d07035..a6dd4b0 100644
+index 113a6478..61568bc6 100644
 --- a/services/FilesService.php
 +++ b/services/FilesService.php
 @@ -10,7 +10,7 @@ class FilesService extends BaseService
@@ -80,18 +90,18 @@ index 7d07035..a6dd4b0 100644
  		{
  			mkdir($this->StoragePath);
 diff --git a/services/StockService.php b/services/StockService.php
-index 9f034a5..fd3c0b7 100644
+index 2261db4e..cd438942 100644
 --- a/services/StockService.php
 +++ b/services/StockService.php
-@@ -1707,7 +1707,7 @@ class StockService extends BaseService
- 			throw new \Exception('No barcode lookup plugin defined');
- 		}
+@@ -1752,7 +1752,7 @@ class StockService extends BaseService
  
--		$path = GROCY_DATAPATH . "/plugins/$pluginName.php";
-+		$path = getenv('GROCY_PLUGIN_DIR') . "/$pluginName.php";
- 		if (file_exists($path))
+ 		// User plugins take precedence
+ 		$standardPluginPath = __DIR__ . "/../plugins/$pluginName.php";
+-		$userPluginPath = GROCY_DATAPATH . "/plugins/$pluginName.php";
++ 		$userPluginPath = getenv('GROCY_PLUGIN_DIR') . "/$pluginName.php";
+ 		if (file_exists($userPluginPath))
  		{
- 			require_once $path;
+ 			require_once $userPluginPath;
 -- 
-2.42.0
+2.47.2
 
diff --git a/pkgs/by-name/gr/grocy/0002-Remove-check-for-config-file-as-it-s-stored-in-etc-g.patch b/pkgs/by-name/gr/grocy/0002-Remove-check-for-config-file-as-it-s-stored-in-etc-g.patch
index 24050f782c48..fd3139ae936e 100644
--- a/pkgs/by-name/gr/grocy/0002-Remove-check-for-config-file-as-it-s-stored-in-etc-g.patch
+++ b/pkgs/by-name/gr/grocy/0002-Remove-check-for-config-file-as-it-s-stored-in-etc-g.patch
@@ -1,6 +1,6 @@
-From b532add2d1287489d4541e79c976bb77795696cd Mon Sep 17 00:00:00 2001
-From: Ember Keske <git@n0emis.eu>
-Date: Wed, 2 Aug 2023 06:36:46 +0200
+From f397d6e82d73761358d815a5ba880a05e7e281c3 Mon Sep 17 00:00:00 2001
+From: Chris Moultrie <tebriel@frodux.in>
+Date: Tue, 4 Mar 2025 08:21:28 -0500
 Subject: [PATCH 2/2] Remove check for config-file as it's stored in /etc/grocy
 
 ---
@@ -8,7 +8,7 @@ Subject: [PATCH 2/2] Remove check for config-file as it's stored in /etc/grocy
  1 file changed, 1 deletion(-)
 
 diff --git a/helpers/PrerequisiteChecker.php b/helpers/PrerequisiteChecker.php
-index 8e12a5c..37b433d 100644
+index 8e12a5c5..37b433db 100644
 --- a/helpers/PrerequisiteChecker.php
 +++ b/helpers/PrerequisiteChecker.php
 @@ -18,7 +18,6 @@ class PrerequisiteChecker
@@ -20,4 +20,5 @@ index 8e12a5c..37b433d 100644
  		self::checkForComposer();
  		self::checkForPhpExtensions();
 -- 
-2.42.0
\ No newline at end of file
+2.47.2
+
diff --git a/pkgs/by-name/gr/grocy/package.nix b/pkgs/by-name/gr/grocy/package.nix
index 18374dbac41a..a1b62e792432 100644
--- a/pkgs/by-name/gr/grocy/package.nix
+++ b/pkgs/by-name/gr/grocy/package.nix
@@ -10,20 +10,20 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "grocy";
-  version = "4.3.0";
+  version = "4.4.2";
 
   src = fetchFromGitHub {
     owner = "grocy";
     repo = "grocy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9Lc3NUZ7Huiyt887kCHL6lshow3+Pqrq8h1NV+CFHGs=";
+    hash = "sha256-jIlFQFXtxZ/rrPs9iSCn32scXPgi1ed4o8qXKm/WrrQ=";
   };
 
-  vendorHash = "sha256-0Hn9dp5ASF0R2L0HTeQ9nSSN7dZgk1a4mv+ZkNMm+k8=";
+  vendorHash = "sha256-cKKJFsDoQqiW7qicZi2sZ6Fmymg/4oU45PWJ0NsjjtY=";
 
   offlineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
-    hash = "sha256-l8uYMBMufbSHhxNxqqA0BqCLqUYubjIpgevaenzy5Ic=";
+    hash = "sha256-iym+kdnjkcQtIIe800Q4BYR7/vLl63XT62FtDJnjqkw=";
   };
 
   nativeBuildInputs = [
