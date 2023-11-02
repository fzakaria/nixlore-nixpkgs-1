From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: NMQT hack patch fix
Date: Thu, 02 Nov 2023 11:37:08 +0000
Message-ID: <264997.patch.a2b55199b433@nixpkgs.nixlore.dev>
In-Reply-To: <264997@nixpkgs.nixlore.dev>
References: <264997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264997/commits/a2b55199b433edabc434469346130391837cad8e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-frameworks/networkmanager-qt.nix      |  1 +
 .../libraries/kde-frameworks/nmqt.patch       | 45 +++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/libraries/kde-frameworks/nmqt.patch

diff --git a/pkgs/development/libraries/kde-frameworks/networkmanager-qt.nix b/pkgs/development/libraries/kde-frameworks/networkmanager-qt.nix
index e9f812d68da8..a9616946f26b 100644
--- a/pkgs/development/libraries/kde-frameworks/networkmanager-qt.nix
+++ b/pkgs/development/libraries/kde-frameworks/networkmanager-qt.nix
@@ -10,4 +10,5 @@ mkDerivation {
   propagatedBuildInputs = [ networkmanager qtbase ];
   outputs = [ "out" "dev" ];
   meta.platforms = lib.platforms.linux;
+  patches = [./nmqt.patch];
 }
diff --git a/pkgs/development/libraries/kde-frameworks/nmqt.patch b/pkgs/development/libraries/kde-frameworks/nmqt.patch
new file mode 100644
index 000000000000..4ac73421095c
--- /dev/null
+++ b/pkgs/development/libraries/kde-frameworks/nmqt.patch
@@ -0,0 +1,45 @@
+diff --git a/src/manager.cpp b/src/manager.cpp
+index 0b7c4f5..0ce20c1 100644
+--- a/src/manager.cpp
++++ b/src/manager.cpp
+@@ -70,7 +70,7 @@ NetworkManager::NetworkManagerPrivate::NetworkManagerPrivate()
+     : watcher(DBUS_SERVICE, QDBusConnection::sessionBus(), QDBusServiceWatcher::WatchForUnregistration, this)
+     , iface(NetworkManager::NetworkManagerPrivate::DBUS_SERVICE, NetworkManager::NetworkManagerPrivate::DBUS_DAEMON_PATH, QDBusConnection::sessionBus())
+ #else
+-    : watcher(DBUS_SERVICE, QDBusConnection::systemBus(), QDBusServiceWatcher::WatchForUnregistration, this)
++    : watcher(DBUS_SERVICE, QDBusConnection::systemBus(), QDBusServiceWatcher::WatchForRegistration | QDBusServiceWatcher::WatchForUnregistration, this)
+     , iface(NetworkManager::NetworkManagerPrivate::DBUS_SERVICE, NetworkManager::NetworkManagerPrivate::DBUS_DAEMON_PATH, QDBusConnection::systemBus())
+ #endif
+     , nmState(NetworkManager::Unknown)
+@@ -106,6 +106,7 @@ NetworkManager::NetworkManagerPrivate::NetworkManagerPrivate()
+                                this,
+                                SLOT(dbusInterfacesAdded(QDBusObjectPath, QVariantMap)));
+ 
++    connect(&watcher, &QDBusServiceWatcher::serviceRegistered, this, &NetworkManagerPrivate::daemonRegistered);
+     connect(&watcher, &QDBusServiceWatcher::serviceUnregistered, this, &NetworkManagerPrivate::daemonUnregistered);
+ 
+     init();
+@@ -899,6 +900,11 @@ void NetworkManager::NetworkManagerPrivate::dbusInterfacesAdded(const QDBusObjec
+         return;
+     }
+ 
++    daemonRegistered();
++}
++
++void NetworkManager::NetworkManagerPrivate::daemonRegistered()
++{
+     init();
+     Q_EMIT serviceAppeared();
+ }
+diff --git a/src/manager_p.h b/src/manager_p.h
+index 2b859ff..81d5a39 100644
+--- a/src/manager_p.h
++++ b/src/manager_p.h
+@@ -120,6 +120,7 @@ protected Q_SLOTS:
+     void dbusPropertiesChanged(const QString &interfaceName, const QVariantMap &properties, const QStringList &invalidatedProperties);
+     void propertiesChanged(const QVariantMap &changedProperties);
+     void dbusInterfacesAdded(const QDBusObjectPath &path, const QVariantMap &addedInterfaces);
++    void daemonRegistered();
+     void daemonUnregistered();
+ 
+ private:
