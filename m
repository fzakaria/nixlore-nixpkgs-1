From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/48] python-dbusmock: fix with __structuredAttrs
Date: Fri, 27 Oct 2023 11:34:30 +0000
Message-ID: <263773.patch.e2b5918096a4@nixpkgs.nixlore.dev>
In-Reply-To: <263773@nixpkgs.nixlore.dev>
References: <263773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263773/commits/e2b5918096a4a8625c419ddbc9f079bc222c596a
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-dbusmock/default.nix               | 50 ++++++++++---------
 1 file changed, 26 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/python-modules/python-dbusmock/default.nix b/pkgs/development/python-modules/python-dbusmock/default.nix
index acb47fceb8b1..3d14fa97e267 100644
--- a/pkgs/development/python-modules/python-dbusmock/default.nix
+++ b/pkgs/development/python-modules/python-dbusmock/default.nix
@@ -29,8 +29,6 @@ in buildPythonPackage rec {
     hash = "sha256-sfvVLPTSTXjwyB0a2NyDIONv01FXZ40nHZwwo3oqI90=";
   };
 
-  SETUPTOOLS_SCM_PRETEND_VERSION = version;
-
   nativeBuildInputs = [
     setuptools-scm
   ];
@@ -48,28 +46,32 @@ in buildPythonPackage rec {
     nose
   ];
 
-  # TODO: Get the rest of these tests running?
-  NOSE_EXCLUDE = lib.concatStringsSep "," [
-    "test_bluez4" # NixOS ships BlueZ5
-    # These appear to fail because they're expecting to run in an Ubuntu chroot?
-    "test_everything" # BlueZ5 OBEX
-    "test_polkitd"
-    "test_consolekit"
-    "test_api"
-    "test_logind"
-    "test_notification_daemon"
-    "test_ofono"
-    "test_gnome_screensaver"
-    "test_cli"
-    "test_timedated"
-    "test_upower"
-    # needs glib
-    "test_accounts_service"
-    # needs dbus-daemon active
-    "test_systemd"
-    # Very slow, consider disabling?
-    # "test_networkmanager"
-  ];
+  env = {
+    # TODO: Get the rest of these tests running?
+    NOSE_EXCLUDE = lib.concatStringsSep "," [
+      "test_bluez4" # NixOS ships BlueZ5
+      # These appear to fail because they're expecting to run in an Ubuntu chroot?
+      "test_everything" # BlueZ5 OBEX
+      "test_polkitd"
+      "test_consolekit"
+      "test_api"
+      "test_logind"
+      "test_notification_daemon"
+      "test_ofono"
+      "test_gnome_screensaver"
+      "test_cli"
+      "test_timedated"
+      "test_upower"
+      # needs glib
+      "test_accounts_service"
+      # needs dbus-daemon active
+      "test_systemd"
+      # Very slow, consider disabling?
+      # "test_networkmanager"
+    ];
+
+    SETUPTOOLS_SCM_PRETEND_VERSION = version;
+  };
 
   checkPhase = ''
     runHook preCheck
