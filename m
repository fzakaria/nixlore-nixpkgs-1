From: "nhnn" <nhnn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] filesender: init at 2.47
Date: Mon, 22 Apr 2024 11:40:10 +0000
Message-ID: <305982.patch.53af4a1877be@nixpkgs.nixlore.dev>
In-Reply-To: <305982@nixpkgs.nixlore.dev>
References: <305982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305982/commits/53af4a1877be8ca1fa75a7fd8969edc8392215cf
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/fi/filesender/package.nix        | 41 +++++++++
 .../fi/filesender/separate_config_dir.patch   | 92 +++++++++++++++++++
 .../fi/filesender/separate_log_dir.patch      | 60 ++++++++++++
 3 files changed, 193 insertions(+)
 create mode 100644 pkgs/by-name/fi/filesender/package.nix
 create mode 100644 pkgs/by-name/fi/filesender/separate_config_dir.patch
 create mode 100644 pkgs/by-name/fi/filesender/separate_log_dir.patch

diff --git a/pkgs/by-name/fi/filesender/package.nix b/pkgs/by-name/fi/filesender/package.nix
new file mode 100644
index 000000000000..9d41ac5b088e
--- /dev/null
+++ b/pkgs/by-name/fi/filesender/package.nix
@@ -0,0 +1,41 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+  nixosTests,
+}:
+stdenv.mkDerivation rec {
+  pname = "filesender";
+  version = "2.47";
+
+  src = fetchFromGitHub {
+    owner = "filesender";
+    repo = "filesender";
+    rev = "filesender-${version}";
+    hash = "sha256-49Yq2JFXA5Izl+QnGvc8hXOHIw52L09CwikGa3+F20s=";
+  };
+
+  patches = [
+    # /nix/store is read-only, but filesender searches config inside of installation directory.
+    # This patch changes search directory to FILESENDER_CONFIG_DIR environment variable.
+    ./separate_config_dir.patch
+    # same as above, but for logs
+    ./separate_log_dir.patch
+  ];
+
+  installPhase = ''
+    mkdir -p $out/
+    cp -R . $out/
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) filesender;
+  };
+
+  meta = {
+    description = "Web application for sending large files to other users";
+    homepage = "https://filesender.org/";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [nhnn];
+  };
+}
diff --git a/pkgs/by-name/fi/filesender/separate_config_dir.patch b/pkgs/by-name/fi/filesender/separate_config_dir.patch
new file mode 100644
index 000000000000..d1626ca14215
--- /dev/null
+++ b/pkgs/by-name/fi/filesender/separate_config_dir.patch
@@ -0,0 +1,92 @@
+diff --git a/classes/utils/Config.class.php b/classes/utils/Config.class.php
+index 163d1c82..58fc20a2 100644
+--- a/classes/utils/Config.class.php
++++ b/classes/utils/Config.class.php
+@@ -30,7 +30,7 @@
+  * OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
+  */
+ 
+-if (!defined('FILESENDER_BASE')) {        // Require environment (fatal)
++if (!defined('FILESENDER_BASE') || !defined("FILESENDER_CONFIG_DIR")) {        // Require environment (fatal)
+     die('Missing environment');
+ }
+ 
+@@ -116,7 +116,7 @@ class Config
+         }
+         
+         // Check if main config exists
+-        $main_config_file = FILESENDER_BASE.'/config/config.php';
++        $main_config_file = FILESENDER_CONFIG_DIR.'/config.php';
+         if (!file_exists($main_config_file)) {
+             throw new ConfigFileMissingException($main_config_file);
+         }
+@@ -136,7 +136,7 @@ class Config
+ 
+ 
+         // load password file if it is there
+-        $pass_config_file = FILESENDER_BASE.'/config/config-passwords.php';
++        $pass_config_file = FILESENDER_CONFIG_DIR.'/config-passwords.php';
+         if (file_exists($pass_config_file)) {
+             $config = array();
+             include_once($pass_config_file);
+@@ -153,7 +153,7 @@ class Config
+                 throw new ConfigBadParameterException('virtualhost');
+             }
+             
+-            $config_file = FILESENDER_BASE.'/config/'.$virtualhost.'/config.php';
++            $config_file = FILESENDER_CONFIG_DIR.$virtualhost.'/config.php';
+             if (!file_exists($config_file)) {
+                 throw new ConfigFileMissingException($config_file);
+             } // Should exist even if empty
+@@ -174,7 +174,7 @@ class Config
+                         }
+                         foreach ($regex_and_configs as $regex => $extra_config_name) {
+                                 if (preg_match('`'.$regex.'`', $auth_attrs[$attr])) {
+-                                        $extra_config_file = FILESENDER_BASE.'/config/config-' . $extra_config_name . '.php';
++                                        $extra_config_file = FILESENDER_CONFIG_DIR.'/config-' . $extra_config_name . '.php';
+                                         if (file_exists($extra_config_file)) {
+                                                 $config = array();
+                                                 include_once($extra_config_file);
+@@ -203,7 +203,7 @@ class Config
+         // Load config overrides if any
+         $overrides_cfg = self::get('config_overrides');
+         if ($overrides_cfg) {
+-            $overrides_file = FILESENDER_BASE.'/config/'.($virtualhost ? $virtualhost.'/' : '').'config_overrides.json';
++            $overrides_file = FILESENDER_CONFIG_DIR.($virtualhost ? $virtualhost.'/' : '').'config_overrides.json';
+             
+             $overrides = file_exists($overrides_file) ? json_decode(trim(file_get_contents($overrides_file))) : new StdClass();
+             
+@@ -430,7 +430,7 @@ class Config
+     public static function getVirtualhosts()
+     {
+         $virtualhosts = array();
+-        foreach (scandir(FILESENDER_BASE.'/config') as $item) {
++        foreach (scandir(FILESENDER_CONFIG_DIR) as $item) {
+             if (!preg_match('`^(.+)\.conf\.php$`', $item, $match)) {
+                 continue;
+             }
+diff --git a/includes/ConfigValidation.php b/includes/ConfigValidation.php
+index 5c1e7f61..cd34c625 100644
+--- a/includes/ConfigValidation.php
++++ b/includes/ConfigValidation.php
+@@ -33,7 +33,7 @@
+ // Require environment (fatal)
+ if(!defined('FILESENDER_BASE')) die('Missing environment');
+ 
+-if(!file_exists(FILESENDER_BASE.'/config/config.php'))
++if(!file_exists(FILESENDER_CONFIG_DIR.'/config.php'))
+     die('Configuration file not found');
+ 
+ ConfigValidator::addCheck('site_url', 'string');
+diff --git a/includes/init.php b/includes/init.php
+index ba7fa82f..f2f51b8f 100644
+--- a/includes/init.php
++++ b/includes/init.php
+@@ -35,6 +35,7 @@ if(PHP_INT_SIZE !== 8) {
+ }
+ 
+ define('FILESENDER_BASE', dirname( __DIR__ ));
++define('FILESENDER_CONFIG_DIR', getenv('FILESENDER_CONFIG_DIR', true) ?: (FILESENDER_BASE.'/config'));
+ 
+ // Include classes autoloader
+ require_once(FILESENDER_BASE.'/classes/autoload.php');
diff --git a/pkgs/by-name/fi/filesender/separate_log_dir.patch b/pkgs/by-name/fi/filesender/separate_log_dir.patch
new file mode 100644
index 000000000000..c961c6a2b469
--- /dev/null
+++ b/pkgs/by-name/fi/filesender/separate_log_dir.patch
@@ -0,0 +1,60 @@
+diff --git a/config/csrf-protector-config.php b/config/csrf-protector-config.php
+index 83759ca4..ea4a3173 100755
+--- a/config/csrf-protector-config.php
++++ b/config/csrf-protector-config.php
+@@ -40,7 +40,7 @@ return array(
+ 	 // The following should be set correctly from your config.php
+ 	 // information
+ 	"jsUrl" => $config['site_url'] . "/js/csrfprotector.js",
+-	"logDirectory" => FILESENDER_BASE.'/log/',
++	"logDirectory" => FILESENDER_LOG_DIR,
+ 
+         // I found that leaving this with the _ as default
+         // caused the implicit token to be stripped
+diff --git a/docs/v2.0/admin/configuration/index.md b/docs/v2.0/admin/configuration/index.md
+index 8f2a24b3..3351f046 100644
+--- a/docs/v2.0/admin/configuration/index.md
++++ b/docs/v2.0/admin/configuration/index.md
+@@ -2877,7 +2877,7 @@ This is only for old, existing transfers which have no roundtriptoken set.
+ * __description:__ defines where FileSender logging is sent.  You can sent logging to a file, to syslog or to the default PHP log facility (as configured through your webserver's PHP module).  The directive takes an array of one or more logging targets. Logging can be sent to multiple targets simultaneously.  Each logging target is a list containing the name of the logging target and a number of attributes which vary per log target.  See below for the exact definiation of each log target.
+ * __mandatory:__ no
+ * __type:__ array of log targets.  Each target has a type and a number of parameters
+-* __default:__  array('type' => 'file', 'path' => FILESENDER_BASE.'/log/', 'rotate' => 'hourly'))
++* __default:__  array('type' => 'file', 'path' => FILESENDER_LOG_DIR, 'rotate' => 'hourly'))
+ * __available:__ since version 2.0
+ * __1.x name:__
+ * __comment:__
+@@ -2960,7 +2960,7 @@ This will log everything to a file in log that is rotated every hour
+ $config['log_facilities'] =
+         array(array(
+             'type' => 'file',
+-            'path' => FILESENDER_BASE.'/log/',
++            'path' => FILESENDER_LOG_DIR,
+             'rotate' => 'hourly'
+         ));
+ </code></pre>
+diff --git a/includes/ConfigDefaults.php b/includes/ConfigDefaults.php
+index 3143d544..6b682008 100644
+--- a/includes/ConfigDefaults.php
++++ b/includes/ConfigDefaults.php
+@@ -224,7 +224,7 @@ $default = array(
+     'log_facilities' => array(
+         array(
+             'type' => 'file',
+-            'path' => FILESENDER_BASE.'/log/',
++            'path' => FILESENDER_LOG_DIR,
+             'rotate' => 'hourly'
+         )
+     ),
+diff --git a/includes/init.php b/includes/init.php
+index f2f51b8f..31812c54 100644
+--- a/includes/init.php
++++ b/includes/init.php
+@@ -36,6 +36,7 @@ if(PHP_INT_SIZE !== 8) {
+ 
+ define('FILESENDER_BASE', dirname( __DIR__ ));
+ define('FILESENDER_CONFIG_DIR', getenv('FILESENDER_CONFIG_DIR', true) ?: (FILESENDER_BASE.'/config'));
++define('FILESENDER_LOG_DIR', getenv('FILESENDER_LOG_DIR', true) ?: (FILESENDER_BASE.'/log'));
+ 
+ // Include classes autoloader
+ require_once(FILESENDER_BASE.'/classes/autoload.php');
