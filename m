From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] lomiri.lomiri-history-service: Rename from lomiri.history-service
Date: Mon, 18 Nov 2024 22:57:49 +0000
Message-ID: <357107.patch.8cb1c3fcdcbf@nixpkgs.nixlore.dev>
In-Reply-To: <357107@nixpkgs.nixlore.dev>
References: <357107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357107/commits/8cb1c3fcdcbf25eb9a937fdf4d701ff8659e7c0d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 87d70198eae37c3eb2c2666b79c9833eb7c1f07c)
---
 .../services/desktop-managers/lomiri.nix      |   2 +-
 pkgs/desktops/lomiri/default.nix              |   3 +-
 .../services/history-service/default.nix      | 169 ------------------
 .../history-service/update_schema.sh.in       |  34 ----
 .../lomiri-history-service/default.nix        | 169 ++++++++++++++++++
 .../update_schema.sh.in                       |  34 ++++
 .../services/telephony-service/default.nix    |   4 +-
 7 files changed, 208 insertions(+), 207 deletions(-)
 delete mode 100644 pkgs/desktops/lomiri/services/history-service/default.nix
 delete mode 100644 pkgs/desktops/lomiri/services/history-service/update_schema.sh.in
 create mode 100644 pkgs/desktops/lomiri/services/lomiri-history-service/default.nix
 create mode 100644 pkgs/desktops/lomiri/services/lomiri-history-service/update_schema.sh.in

diff --git a/nixos/modules/services/desktop-managers/lomiri.nix b/nixos/modules/services/desktop-managers/lomiri.nix
index c8faa352a644..8d245ce0050c 100644
--- a/nixos/modules/services/desktop-managers/lomiri.nix
+++ b/nixos/modules/services/desktop-managers/lomiri.nix
@@ -79,7 +79,6 @@ in
           ])
           ++ (with pkgs.lomiri; [
             hfd-service
-            history-service
             libusermetrics
             lomiri
             lomiri-calculator-app
@@ -90,6 +89,7 @@ in
             lomiri-download-manager
             lomiri-filemanager-app
             lomiri-gallery-app
+            lomiri-history-service
             lomiri-polkit-agent
             lomiri-schemas # exposes some required dbus interfaces
             lomiri-session # wrappers to properly launch the session
diff --git a/pkgs/desktops/lomiri/default.nix b/pkgs/desktops/lomiri/default.nix
index c4794109b862..a8577bbf4123 100644
--- a/pkgs/desktops/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/default.nix
@@ -58,8 +58,8 @@ let
       biometryd = callPackage ./services/biometryd { };
       lomiri-content-hub = callPackage ./services/lomiri-content-hub { };
       hfd-service = callPackage ./services/hfd-service { };
-      history-service = callPackage ./services/history-service { };
       lomiri-download-manager = callPackage ./services/lomiri-download-manager { };
+      lomiri-history-service = callPackage ./services/lomiri-history-service { };
       lomiri-indicator-network = callPackage ./services/lomiri-indicator-network { };
       lomiri-polkit-agent = callPackage ./services/lomiri-polkit-agent { };
       lomiri-thumbnailer = callPackage ./services/lomiri-thumbnailer { };
@@ -71,5 +71,6 @@ in
 lib.makeScope libsForQt5.newScope packages
 // lib.optionalAttrs config.allowAliases {
   content-hub = lib.warn "`content-hub` was renamed to `lomiri-content-hub`." pkgs.lomiri.lomiri-content-hub; # Added on 2024-09-11
+  history-service = lib.warn "`history-service` was renamed to `lomiri-history-service`." pkgs.lomiri.lomiri-history-service; # Added on 2024-11-11
   lomiri-system-settings-security-privacy = lib.warn "`lomiri-system-settings-security-privacy` upstream was merged into `lomiri-system-settings`. Please use `pkgs.lomiri.lomiri-system-settings-unwrapped` if you need to directly access the plugins that belonged to this project." pkgs.lomiri.lomiri-system-settings-unwrapped; # Added on 2024-08-08
 }
diff --git a/pkgs/desktops/lomiri/services/history-service/default.nix b/pkgs/desktops/lomiri/services/history-service/default.nix
deleted file mode 100644
index fe55f8d65532..000000000000
--- a/pkgs/desktops/lomiri/services/history-service/default.nix
+++ /dev/null
@@ -1,169 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  gitUpdater,
-  testers,
-  cmake,
-  dbus,
-  dbus-test-runner,
-  dconf,
-  gnome-keyring,
-  libphonenumber,
-  libqtdbustest,
-  pkg-config,
-  protobuf,
-  qtbase,
-  qtdeclarative,
-  qtpim,
-  sqlite,
-  telepathy,
-  telepathy-mission-control,
-  validatePkgConfig,
-  wrapQtAppsHook,
-  xvfb-run,
-}:
-
-let
-  replaceDbusService =
-    pkg: name:
-    "--replace-fail \"\\\${DBUS_SERVICES_DIR}/${name}\" \"${pkg}/share/dbus-1/services/${name}\"";
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "history-service";
-  version = "0.6";
-
-  src = fetchFromGitLab {
-    owner = "ubports";
-    repo = "development/core/history-service";
-    rev = finalAttrs.version;
-    hash = "sha256-pcTYuumywTarW+ZciwwvmmBQQH6aq4+FdVjV62VzSZU=";
-  };
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  postPatch =
-    ''
-      # Upstream's way of generating their schema doesn't work for us, don't quite understand why.
-      # (gdb) bt
-      # #0  QSQLiteResult::prepare (this=0x4a4650, query=...) at qsql_sqlite.cpp:406
-      # #1  0x00007ffff344bcf4 in QSQLiteResult::reset (this=0x4a4650, query=...) at qsql_sqlite.cpp:378
-      # #2  0x00007ffff7f95f39 in QSqlQuery::exec (this=this@entry=0x7fffffffaad8, query=...) at kernel/qsqlquery.cpp:406
-      # #3  0x00000000004084cb in SQLiteDatabase::dumpSchema (this=<optimized out>) at /build/source/plugins/sqlite/sqlitedatabase.cpp:148
-      # #4  0x0000000000406d70 in main (argc=<optimized out>, argv=<optimized out>)
-      #     at /build/source/plugins/sqlite/schema/generate_schema.cpp:56
-      # (gdb) p lastError().driverText().toStdString()
-      # $17 = {_M_dataplus = {<std::allocator<char>> = {<std::__new_allocator<char>> = {<No data fields>}, <No data fields>},
-      #     _M_p = 0x4880d0 "Unable to execute statement"}, _M_string_length = 27, {
-      #     _M_local_buf = "\033\000\000\000\000\000\000\000+\344\371\367\377\177\000", _M_allocated_capacity = 27}}
-      # (gdb) p lastError().databaseText().toStdString()
-      # $18 = {_M_dataplus = {<std::allocator<char>> = {<std::__new_allocator<char>> = {<No data fields>}, <No data fields>},
-      #     _M_p = 0x48c480 "no such column: rowid"}, _M_string_length = 21, {
-      #     _M_local_buf = "\025\000\000\000\000\000\000\000A\344\371\367\377\177\000", _M_allocated_capacity = 21}}
-      #
-      # This makes the tests stall indefinitely and breaks history-service usage.
-      # This replacement script should hopefully achieve the same / a similar-enough result with just sqlite
-      cp ${./update_schema.sh.in} plugins/sqlite/schema/update_schema.sh.in
-
-      # Uses pkg_get_variable, cannot substitute prefix with that
-      substituteInPlace daemon/CMakeLists.txt \
-        --replace-fail 'pkg_get_variable(SYSTEMD_USER_UNIT_DIR systemd systemduserunitdir)' 'set(SYSTEMD_USER_UNIT_DIR "''${CMAKE_INSTALL_PREFIX}/lib/systemd/user")'
-
-      # Queries qmake for the QML installation path, which returns a reference to Qt5's build directory
-      substituteInPlace CMakeLists.txt \
-        --replace-fail "\''${QMAKE_EXECUTABLE} -query QT_INSTALL_QML" "echo $out/${qtbase.qtQmlPrefix}"
-    ''
-    + lib.optionalString finalAttrs.finalPackage.doCheck ''
-      # Tests launch these DBus services, fix paths related to them
-      substituteInPlace tests/common/dbus-services/CMakeLists.txt \
-        ${replaceDbusService telepathy-mission-control "org.freedesktop.Telepathy.MissionControl5.service"} \
-        ${replaceDbusService telepathy-mission-control "org.freedesktop.Telepathy.AccountManager.service"} \
-        ${replaceDbusService dconf "ca.desrt.dconf.service"}
-
-      substituteInPlace cmake/modules/GenerateTest.cmake \
-        --replace-fail '/usr/lib/dconf' '${lib.getLib dconf}/libexec' \
-        --replace-fail '/usr/lib/telepathy' '${lib.getLib telepathy-mission-control}/libexec'
-    '';
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    sqlite
-    validatePkgConfig
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    libphonenumber
-    protobuf
-    qtbase
-    qtdeclarative
-    qtpim
-    telepathy
-  ];
-
-  nativeCheckInputs = [
-    dbus
-    dbus-test-runner
-    dconf
-    gnome-keyring
-    telepathy-mission-control
-    xvfb-run
-  ];
-
-  cmakeFlags = [
-    # Many deprecation warnings with Qt 5.15
-    (lib.cmakeBool "ENABLE_WERROR" false)
-    (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" (
-      lib.concatStringsSep ";" [
-        # DaemonTest is flaky
-        # https://gitlab.com/ubports/development/core/history-service/-/issues/13
-        "-E"
-        "^DaemonTest"
-      ]
-    ))
-  ];
-
-  preBuild = ''
-    # SQLiteDatabase is used on host to generate SQL schemas
-    # Tests also need this to use SQLiteDatabase for verifying correct behaviour
-    export QT_PLUGIN_PATH=${lib.getBin qtbase}/${qtbase.qtPluginPrefix}
-  '';
-
-  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-
-  # Starts & talks to D-Bus services, breaks with parallelism
-  enableParallelChecking = false;
-
-  preCheck = ''
-    export QT_PLUGIN_PATH=${lib.getBin qtpim}/${qtbase.qtPluginPrefix}:$QT_PLUGIN_PATH
-    export HOME=$PWD
-  '';
-
-  passthru = {
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
-  };
-
-  meta = {
-    description = "Service that provides call log and conversation history";
-    longDescription = ''
-      History service provides the database and an API to store/retrieve the call log (used by dialer-app) and the sms/mms history (used by messaging-app).
-
-      See as well telepathy-ofono for incoming message events.
-
-      Database location: ~/.local/share/history-service/history.sqlite
-    '';
-    homepage = "https://gitlab.com/ubports/development/core/history-service";
-    changelog = "https://gitlab.com/ubports/development/core/history-service/-/blob/${finalAttrs.version}/ChangeLog";
-    license = lib.licenses.gpl3Only;
-    maintainers = lib.teams.lomiri.members;
-    platforms = lib.platforms.linux;
-    pkgConfigModules = [ "lomiri-history-service" ];
-  };
-})
diff --git a/pkgs/desktops/lomiri/services/history-service/update_schema.sh.in b/pkgs/desktops/lomiri/services/history-service/update_schema.sh.in
deleted file mode 100644
index 3911c59ebe3a..000000000000
--- a/pkgs/desktops/lomiri/services/history-service/update_schema.sh.in
+++ /dev/null
@@ -1,34 +0,0 @@
-#!/bin/sh
-
-if [ $# -lt 3 ]; then
-    echo "Usage: $0 <source directory> <target file> <version info file>"
-    exit 1
-fi
-
-SOURCE_DIR=$1
-TARGET_FILE=$2
-VERSION_FILE=$3
-
-VERSION="1"
-LATEST_VERSION="1"
-MERGED_COMMANDS="merged.sql"
-
-[ -e $MERGED_COMMANDS ] && rm $MERGED_COMMANDS
-SCHEMA_FILE="$SOURCE_DIR/v${VERSION}.sql"
-while [ -e $SCHEMA_FILE ]; do
-    cat $SCHEMA_FILE >> $MERGED_COMMANDS
-    LATEST_VERSION=$VERSION
-    VERSION=$(($VERSION+1))
-    SCHEMA_FILE="$SOURCE_DIR/v${VERSION}.sql"
-done
-
-# To output the schema
-echo ".fullschema" >> $MERGED_COMMANDS
-
-# The schemas may use functions that history-service defines in C which don't affect the generated schema in a meaningful way.
-# sqlite will return an error after processing queries with such function calls, so remove them.
-sed -i -e '/normalizeId(/d' $MERGED_COMMANDS
-
-sqlite3 <$MERGED_COMMANDS >$TARGET_FILE
-
-echo $LATEST_VERSION > $VERSION_FILE
diff --git a/pkgs/desktops/lomiri/services/lomiri-history-service/default.nix b/pkgs/desktops/lomiri/services/lomiri-history-service/default.nix
new file mode 100644
index 000000000000..f4f793cf577e
--- /dev/null
+++ b/pkgs/desktops/lomiri/services/lomiri-history-service/default.nix
@@ -0,0 +1,169 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  gitUpdater,
+  testers,
+  cmake,
+  dbus,
+  dbus-test-runner,
+  dconf,
+  gnome-keyring,
+  libphonenumber,
+  libqtdbustest,
+  pkg-config,
+  protobuf,
+  qtbase,
+  qtdeclarative,
+  qtpim,
+  sqlite,
+  telepathy,
+  telepathy-mission-control,
+  validatePkgConfig,
+  wrapQtAppsHook,
+  xvfb-run,
+}:
+
+let
+  replaceDbusService =
+    pkg: name:
+    "--replace-fail \"\\\${DBUS_SERVICES_DIR}/${name}\" \"${pkg}/share/dbus-1/services/${name}\"";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lomiri-history-service";
+  version = "0.6";
+
+  src = fetchFromGitLab {
+    owner = "ubports";
+    repo = "development/core/history-service";
+    rev = finalAttrs.version;
+    hash = "sha256-pcTYuumywTarW+ZciwwvmmBQQH6aq4+FdVjV62VzSZU=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  postPatch =
+    ''
+      # Upstream's way of generating their schema doesn't work for us, don't quite understand why.
+      # (gdb) bt
+      # #0  QSQLiteResult::prepare (this=0x4a4650, query=...) at qsql_sqlite.cpp:406
+      # #1  0x00007ffff344bcf4 in QSQLiteResult::reset (this=0x4a4650, query=...) at qsql_sqlite.cpp:378
+      # #2  0x00007ffff7f95f39 in QSqlQuery::exec (this=this@entry=0x7fffffffaad8, query=...) at kernel/qsqlquery.cpp:406
+      # #3  0x00000000004084cb in SQLiteDatabase::dumpSchema (this=<optimized out>) at /build/source/plugins/sqlite/sqlitedatabase.cpp:148
+      # #4  0x0000000000406d70 in main (argc=<optimized out>, argv=<optimized out>)
+      #     at /build/source/plugins/sqlite/schema/generate_schema.cpp:56
+      # (gdb) p lastError().driverText().toStdString()
+      # $17 = {_M_dataplus = {<std::allocator<char>> = {<std::__new_allocator<char>> = {<No data fields>}, <No data fields>},
+      #     _M_p = 0x4880d0 "Unable to execute statement"}, _M_string_length = 27, {
+      #     _M_local_buf = "\033\000\000\000\000\000\000\000+\344\371\367\377\177\000", _M_allocated_capacity = 27}}
+      # (gdb) p lastError().databaseText().toStdString()
+      # $18 = {_M_dataplus = {<std::allocator<char>> = {<std::__new_allocator<char>> = {<No data fields>}, <No data fields>},
+      #     _M_p = 0x48c480 "no such column: rowid"}, _M_string_length = 21, {
+      #     _M_local_buf = "\025\000\000\000\000\000\000\000A\344\371\367\377\177\000", _M_allocated_capacity = 21}}
+      #
+      # This makes the tests stall indefinitely and breaks history-service usage.
+      # This replacement script should hopefully achieve the same / a similar-enough result with just sqlite
+      cp ${./update_schema.sh.in} plugins/sqlite/schema/update_schema.sh.in
+
+      # Uses pkg_get_variable, cannot substitute prefix with that
+      substituteInPlace daemon/CMakeLists.txt \
+        --replace-fail 'pkg_get_variable(SYSTEMD_USER_UNIT_DIR systemd systemduserunitdir)' 'set(SYSTEMD_USER_UNIT_DIR "''${CMAKE_INSTALL_PREFIX}/lib/systemd/user")'
+
+      # Queries qmake for the QML installation path, which returns a reference to Qt5's build directory
+      substituteInPlace CMakeLists.txt \
+        --replace-fail "\''${QMAKE_EXECUTABLE} -query QT_INSTALL_QML" "echo $out/${qtbase.qtQmlPrefix}"
+    ''
+    + lib.optionalString finalAttrs.finalPackage.doCheck ''
+      # Tests launch these DBus services, fix paths related to them
+      substituteInPlace tests/common/dbus-services/CMakeLists.txt \
+        ${replaceDbusService telepathy-mission-control "org.freedesktop.Telepathy.MissionControl5.service"} \
+        ${replaceDbusService telepathy-mission-control "org.freedesktop.Telepathy.AccountManager.service"} \
+        ${replaceDbusService dconf "ca.desrt.dconf.service"}
+
+      substituteInPlace cmake/modules/GenerateTest.cmake \
+        --replace-fail '/usr/lib/dconf' '${lib.getLib dconf}/libexec' \
+        --replace-fail '/usr/lib/telepathy' '${lib.getLib telepathy-mission-control}/libexec'
+    '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    sqlite
+    validatePkgConfig
+    wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libphonenumber
+    protobuf
+    qtbase
+    qtdeclarative
+    qtpim
+    telepathy
+  ];
+
+  nativeCheckInputs = [
+    dbus
+    dbus-test-runner
+    dconf
+    gnome-keyring
+    telepathy-mission-control
+    xvfb-run
+  ];
+
+  cmakeFlags = [
+    # Many deprecation warnings with Qt 5.15
+    (lib.cmakeBool "ENABLE_WERROR" false)
+    (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" (
+      lib.concatStringsSep ";" [
+        # DaemonTest is flaky
+        # https://gitlab.com/ubports/development/core/history-service/-/issues/13
+        "-E"
+        "^DaemonTest"
+      ]
+    ))
+  ];
+
+  preBuild = ''
+    # SQLiteDatabase is used on host to generate SQL schemas
+    # Tests also need this to use SQLiteDatabase for verifying correct behaviour
+    export QT_PLUGIN_PATH=${lib.getBin qtbase}/${qtbase.qtPluginPrefix}
+  '';
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  # Starts & talks to D-Bus services, breaks with parallelism
+  enableParallelChecking = false;
+
+  preCheck = ''
+    export QT_PLUGIN_PATH=${lib.getBin qtpim}/${qtbase.qtPluginPrefix}:$QT_PLUGIN_PATH
+    export HOME=$PWD
+  '';
+
+  passthru = {
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    updateScript = gitUpdater { };
+  };
+
+  meta = {
+    description = "Service that provides call log and conversation history";
+    longDescription = ''
+      History service provides the database and an API to store/retrieve the call log (used by dialer-app) and the sms/mms history (used by messaging-app).
+
+      See as well telepathy-ofono for incoming message events.
+
+      Database location: ~/.local/share/history-service/history.sqlite
+    '';
+    homepage = "https://gitlab.com/ubports/development/core/lomiri-history-service";
+    changelog = "https://gitlab.com/ubports/development/core/lomiri-history-service/-/blob/${finalAttrs.version}/ChangeLog";
+    license = lib.licenses.gpl3Only;
+    maintainers = lib.teams.lomiri.members;
+    platforms = lib.platforms.linux;
+    pkgConfigModules = [ "lomiri-history-service" ];
+  };
+})
diff --git a/pkgs/desktops/lomiri/services/lomiri-history-service/update_schema.sh.in b/pkgs/desktops/lomiri/services/lomiri-history-service/update_schema.sh.in
new file mode 100644
index 000000000000..358990b32410
--- /dev/null
+++ b/pkgs/desktops/lomiri/services/lomiri-history-service/update_schema.sh.in
@@ -0,0 +1,34 @@
+#!/bin/sh
+
+if [ $# -lt 3 ]; then
+    echo "Usage: $0 <source directory> <target file> <version info file>"
+    exit 1
+fi
+
+SOURCE_DIR=$1
+TARGET_FILE=$2
+VERSION_FILE=$3
+
+VERSION="1"
+LATEST_VERSION="1"
+MERGED_COMMANDS="merged.sql"
+
+[ -e $MERGED_COMMANDS ] && rm $MERGED_COMMANDS
+SCHEMA_FILE="$SOURCE_DIR/v${VERSION}.sql"
+while [ -e $SCHEMA_FILE ]; do
+    cat $SCHEMA_FILE >> $MERGED_COMMANDS
+    LATEST_VERSION=$VERSION
+    VERSION=$(($VERSION+1))
+    SCHEMA_FILE="$SOURCE_DIR/v${VERSION}.sql"
+done
+
+# To output the schema
+echo ".fullschema" >> $MERGED_COMMANDS
+
+# The schemas may use functions that lomiri-history-service defines in C which don't affect the generated schema in a meaningful way.
+# sqlite will return an error after processing queries with such function calls, so remove them.
+sed -i -e '/normalizeId(/d' $MERGED_COMMANDS
+
+sqlite3 <$MERGED_COMMANDS >$TARGET_FILE
+
+echo $LATEST_VERSION > $VERSION_FILE
diff --git a/pkgs/desktops/lomiri/services/telephony-service/default.nix b/pkgs/desktops/lomiri/services/telephony-service/default.nix
index fc8e29dbfc8b..c7b3dbf27aeb 100644
--- a/pkgs/desktops/lomiri/services/telephony-service/default.nix
+++ b/pkgs/desktops/lomiri/services/telephony-service/default.nix
@@ -15,11 +15,11 @@
   gettext,
   glib,
   gnome-keyring,
-  history-service,
   libnotify,
   libphonenumber,
   libpulseaudio,
   libusermetrics,
+  lomiri-history-service,
   lomiri-url-dispatcher,
   makeWrapper,
   pkg-config,
@@ -111,11 +111,11 @@ stdenv.mkDerivation (finalAttrs: {
     dconf
     gettext
     glib
-    history-service
     libnotify
     libphonenumber
     libpulseaudio
     libusermetrics
+    lomiri-history-service
     lomiri-url-dispatcher
     protobuf
     (python3.withPackages (
