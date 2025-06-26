From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] maliit-framework: Allow a wrapper to tell maliit where to find plugins at
Date: Thu, 26 Jun 2025 10:39:30 +0000
Message-ID: <420192.patch.89296a7d0ff4@nixpkgs.nixlore.dev>
In-Reply-To: <420192@nixpkgs.nixlore.dev>
References: <420192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420192/commits/89296a7d0ff481c5659bb8d3f4ab24f772675619
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it will only look for plugins in a hardcoded location within its $out, meaning that no plugin can ever be found and launched.
---
 ...external-wrapper-to-point-to-plugins.patch | 40 +++++++++++++++++++
 .../misc/maliit-framework/default.nix         |  4 ++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/applications/misc/maliit-framework/2000-Allow-external-wrapper-to-point-to-plugins.patch

diff --git a/pkgs/applications/misc/maliit-framework/2000-Allow-external-wrapper-to-point-to-plugins.patch b/pkgs/applications/misc/maliit-framework/2000-Allow-external-wrapper-to-point-to-plugins.patch
new file mode 100644
index 000000000000..461cb79a9b57
--- /dev/null
+++ b/pkgs/applications/misc/maliit-framework/2000-Allow-external-wrapper-to-point-to-plugins.patch
@@ -0,0 +1,40 @@
+From e57d7e713001da190cdcc8d2f127b95a517f314c Mon Sep 17 00:00:00 2001
+From: OPNA2608 <opna2608@protonmail.com>
+Date: Mon, 23 Jun 2025 15:31:28 +0200
+Subject: [PATCH] src/mimpluginmanager.cpp: Allow external wrapper to collect
+ plugins
+
+Plugins will be looked up in NIX_MALIIT_PLUGINS_DIR if envvar exists. Then the regular (normally empty) path.
+---
+ src/mimpluginmanager.cpp | 8 +++++++-
+ 1 file changed, 7 insertions(+), 1 deletion(-)
+
+diff --git a/src/mimpluginmanager.cpp b/src/mimpluginmanager.cpp
+index b5048a6..dd500f2 100644
+--- a/src/mimpluginmanager.cpp
++++ b/src/mimpluginmanager.cpp
+@@ -40,6 +40,7 @@
+ 
+ namespace
+ {
++    const QString NixWrapperPluginLocation = qgetenv("NIX_MALIIT_PLUGINS_DIR");
+     const QString DefaultPluginLocation(MALIIT_PLUGINS_DIR);
+ 
+     const char * const VisualizationAttribute = "visualizationPriority";
+@@ -1188,7 +1189,12 @@ MIMPluginManager::MIMPluginManager(const QSharedPointer<MInputContextConnection>
+     connect(d->attributeExtensionManager.data(), SIGNAL(globalAttributeChanged(MAttributeExtensionId,QString,QString,QVariant)),
+             this, SLOT(onGlobalAttributeChanged(MAttributeExtensionId,QString,QString,QVariant)));
+ 
+-    d->paths        = MImSettings(MImPluginPaths).value(QStringList(DefaultPluginLocation)).toStringList();
++    QStringList pluginPaths;
++    if (!NixWrapperPluginLocation.isEmpty()) {
++        pluginPaths << NixWrapperPluginLocation;
++    }
++    pluginPaths << DefaultPluginLocation;
++    d->paths        = MImSettings(MImPluginPaths).value(pluginPaths).toStringList();
+     d->blacklist    = MImSettings(MImPluginDisabled).value().toStringList();
+ 
+     d->loadPlugins();
+-- 
+2.49.0
+
diff --git a/pkgs/applications/misc/maliit-framework/default.nix b/pkgs/applications/misc/maliit-framework/default.nix
index 0343f7e50ad3..d583012126e9 100644
--- a/pkgs/applications/misc/maliit-framework/default.nix
+++ b/pkgs/applications/misc/maliit-framework/default.nix
@@ -38,6 +38,10 @@ mkDerivation {
     hash = "sha256-iwWLnstQMG8F6uE5rKF6t2X43sXQuR/rIho2RN/D9jE=";
   };
 
+  patches = [
+    ./2000-Allow-external-wrapper-to-point-to-plugins.patch
+  ];
+
   postPatch = ''
     # Fix doubled prefix
     substituteInPlace src/maliit-plugins.prf.in \
