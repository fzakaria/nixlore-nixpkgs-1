From: "Andriy Mykhaylyk" <erp.lsf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] upadte patch for Grocy
Date: Sun, 02 Mar 2025 17:45:27 +0000
Message-ID: <386436.patch.bece112561bf@nixpkgs.nixlore.dev>
In-Reply-To: <386436@nixpkgs.nixlore.dev>
References: <386436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386436/commits/bece112561bf5a710f346e98d7f3feca577227c0
X-GitHub-Login: erplsf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-Define-configs-with-env-vars.patch   | 51 ++++++++++---------
 1 file changed, 26 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/gr/grocy/0001-Define-configs-with-env-vars.patch b/pkgs/by-name/gr/grocy/0001-Define-configs-with-env-vars.patch
index 75aa54f9c9c2..7233d190520e 100644
--- a/pkgs/by-name/gr/grocy/0001-Define-configs-with-env-vars.patch
+++ b/pkgs/by-name/gr/grocy/0001-Define-configs-with-env-vars.patch
@@ -1,17 +1,18 @@
-From 231ee836e357b83cc2fc0a3a977f74839308ec68 Mon Sep 17 00:00:00 2001
-From: Ember Keske <git@n0emis.eu>
-Date: Wed, 2 Aug 2023 06:36:02 +0200
-Subject: [PATCH 1/2] Define configs with env vars
+From 6b7501e2613138885175aedfeebc9957207f07a1 Mon Sep 17 00:00:00 2001
+From: Andriy Mykhaylyk <erp.lsf@gmail.com>
+Date: Sun, 2 Mar 2025 18:19:54 +0100
+Subject: [PATCH 2/2] Define configs with env vars
 
 ---
- app.php                      | 6 +++---
- services/DatabaseService.php | 2 +-
- services/FilesService.php    | 2 +-
- services/StockService.php    | 2 +-
- 4 files changed, 6 insertions(+), 6 deletions(-)
+ app.php                           | 6 +++---
+ controllers/BaseApiController.php | 2 +-
+ services/DatabaseService.php      | 2 +-
+ services/FilesService.php         | 2 +-
+ services/StockService.php         | 2 +-
+ 5 files changed, 7 insertions(+), 7 deletions(-)
 
 diff --git a/app.php b/app.php
-index bc5b1b3..26f7687 100644
+index 9cdd14e5..3b8f0a5d 100644
 --- a/app.php
 +++ b/app.php
 @@ -12,7 +12,7 @@ use Slim\Views\Blade;
@@ -23,7 +24,7 @@ index bc5b1b3..26f7687 100644
  require_once __DIR__ . '/config-dist.php'; // For not in own config defined values we use the default ones
  require_once __DIR__ . '/helpers/ConfigurationValidator.php';
  
-@@ -64,7 +64,7 @@ $app = AppFactory::create();
+@@ -85,7 +85,7 @@ $app = AppFactory::create();
  $container = $app->getContainer();
  $container->set('view', function (Container $container)
  {
@@ -32,7 +33,7 @@ index bc5b1b3..26f7687 100644
  });
  
  $container->set('UrlManager', function (Container $container)
-@@ -106,7 +106,7 @@ $errorMiddleware->setDefaultErrorHandler(
+@@ -127,7 +127,7 @@ $errorMiddleware->setDefaultErrorHandler(
  
  $app->add(new CorsMiddleware($app->getResponseFactory()));
  
@@ -42,7 +43,7 @@ index bc5b1b3..26f7687 100644
  ob_clean(); // No response output before here
  $app->run();
 diff --git a/controllers/BaseApiController.php b/controllers/BaseApiController.php
-index 5941e348..e5b02af4 100644
+index 5941e348..9283ba93 100644
 --- a/controllers/BaseApiController.php
 +++ b/controllers/BaseApiController.php
 @@ -162,7 +162,7 @@ class BaseApiController extends BaseController
@@ -55,10 +56,10 @@ index 5941e348..e5b02af4 100644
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
  
@@ -67,7 +68,7 @@ index ba79a73..12a851a 100644
  	}
  }
 diff --git a/services/FilesService.php b/services/FilesService.php
-index 7d07035..a6dd4b0 100644
+index 113a6478..61568bc6 100644
 --- a/services/FilesService.php
 +++ b/services/FilesService.php
 @@ -10,7 +10,7 @@ class FilesService extends BaseService
@@ -80,18 +81,18 @@ index 7d07035..a6dd4b0 100644
  		{
  			mkdir($this->StoragePath);
 diff --git a/services/StockService.php b/services/StockService.php
-index 9f034a5..fd3c0b7 100644
+index 2261db4e..669f46f1 100644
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
++		$userPluginPath = getenv('GROCY_PLUGIN_DIR') . "/$pluginName.php";
+ 		if (file_exists($userPluginPath))
  		{
- 			require_once $path;
+ 			require_once $userPluginPath;
 -- 
-2.42.0
+2.47.0
 
