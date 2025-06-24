From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clamav: fix tests on sandboxed Darwin
Date: Tue, 24 Jun 2025 13:42:55 +0000
Message-ID: <419567.patch.e014371c4039@nixpkgs.nixlore.dev>
In-Reply-To: <419567@nixpkgs.nixlore.dev>
References: <419567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419567/commits/e014371c40390d55f557d682bb9eed7d04279492
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5e3aab16040afe6fed8d31aa9d08441992126889)
---
 pkgs/tools/security/clamav/default.nix        |  9 +++---
 .../clamav/remove-freshclam-test.patch        | 20 -------------
 ...e-cofiguration-file-install-location.patch | 29 -------------------
 ...-configuration-file-install-location.patch | 29 +++++++++++++++++++
 ...xistent-file-with-proper-permissions.patch | 13 +++++++++
 5 files changed, 47 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/tools/security/clamav/remove-freshclam-test.patch
 delete mode 100644 pkgs/tools/security/clamav/sample-cofiguration-file-install-location.patch
 create mode 100644 pkgs/tools/security/clamav/sample-configuration-file-install-location.patch
 create mode 100644 pkgs/tools/security/clamav/use-non-existent-file-with-proper-permissions.patch

diff --git a/pkgs/tools/security/clamav/default.nix b/pkgs/tools/security/clamav/default.nix
index afa9701563db..501a16425126 100644
--- a/pkgs/tools/security/clamav/default.nix
+++ b/pkgs/tools/security/clamav/default.nix
@@ -35,9 +35,8 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
-    # Flaky test, remove this when https://github.com/Cisco-Talos/clamav/issues/343 is fixed
-    ./remove-freshclam-test.patch
-    ./sample-cofiguration-file-install-location.patch
+    ./sample-configuration-file-install-location.patch
+    ./use-non-existent-file-with-proper-permissions.patch
   ];
 
   enableParallelBuilding = true;
@@ -73,7 +72,9 @@ stdenv.mkDerivation rec {
     "-DAPP_CONFIG_DIRECTORY=/etc/clamav"
   ];
 
-  doCheck = true;
+  # Seems to only fail on x86_64-darwin with sandboxing
+  doCheck = !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64);
+  __darwinAllowLocalNetworking = true;
 
   checkInputs = [
     python3.pkgs.pytest
diff --git a/pkgs/tools/security/clamav/remove-freshclam-test.patch b/pkgs/tools/security/clamav/remove-freshclam-test.patch
deleted file mode 100644
index 93078b52aaad..000000000000
--- a/pkgs/tools/security/clamav/remove-freshclam-test.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/unit_tests/CMakeLists.txt b/unit_tests/CMakeLists.txt
-index 1460357ba..1194abc9d 100644
---- a/unit_tests/CMakeLists.txt
-+++ b/unit_tests/CMakeLists.txt
-@@ -371,15 +371,6 @@ if(ENABLE_APP)
-         set_property(TEST clamd_valgrind PROPERTY ENVIRONMENT ${ENVIRONMENT} VALGRIND=${Valgrind_EXECUTABLE})
-     endif()
- 
--    add_test(NAME freshclam COMMAND ${PythonTest_COMMAND};freshclam_test.py
--        WORKING_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR})
--    set_property(TEST freshclam PROPERTY ENVIRONMENT ${ENVIRONMENT})
--    if(Valgrind_FOUND)
--        add_test(NAME freshclam_valgrind COMMAND ${PythonTest_COMMAND};freshclam_test.py
--            WORKING_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR})
--        set_property(TEST freshclam_valgrind PROPERTY ENVIRONMENT ${ENVIRONMENT} VALGRIND=${Valgrind_EXECUTABLE})
--    endif()
--
-     add_test(NAME sigtool COMMAND ${PythonTest_COMMAND};sigtool_test.py
-         WORKING_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR})
-     set_property(TEST sigtool PROPERTY ENVIRONMENT ${ENVIRONMENT})
diff --git a/pkgs/tools/security/clamav/sample-cofiguration-file-install-location.patch b/pkgs/tools/security/clamav/sample-cofiguration-file-install-location.patch
deleted file mode 100644
index 46444627dd38..000000000000
--- a/pkgs/tools/security/clamav/sample-cofiguration-file-install-location.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-diff --git a/etc/CMakeLists.txt b/etc/CMakeLists.txt
-index 826fff1..3cefc34 100644
---- a/etc/CMakeLists.txt
-+++ b/etc/CMakeLists.txt
-@@ -6,14 +6,14 @@ install(
-     FILES
-         ${CMAKE_CURRENT_SOURCE_DIR}/clamd.conf.sample
-     DESTINATION
--        ${APP_CONFIG_DIRECTORY}
-+        ${CMAKE_INSTALL_PREFIX}/${APP_CONFIG_DIRECTORY}
-     COMPONENT programs)
- 
- install(
-     FILES
-         ${CMAKE_CURRENT_SOURCE_DIR}/freshclam.conf.sample
-     DESTINATION
--        ${APP_CONFIG_DIRECTORY}
-+        ${CMAKE_INSTALL_PREFIX}/${APP_CONFIG_DIRECTORY}
-     COMPONENT programs)
- 
- if(ENABLE_MILTER)
-@@ -21,6 +21,6 @@ if(ENABLE_MILTER)
-         FILES
-             ${CMAKE_CURRENT_SOURCE_DIR}/clamav-milter.conf.sample
-         DESTINATION
--            ${APP_CONFIG_DIRECTORY}
-+            ${CMAKE_INSTALL_PREFIX}/${APP_CONFIG_DIRECTORY}
-         COMPONENT programs)
- endif()
diff --git a/pkgs/tools/security/clamav/sample-configuration-file-install-location.patch b/pkgs/tools/security/clamav/sample-configuration-file-install-location.patch
new file mode 100644
index 000000000000..46444627dd38
--- /dev/null
+++ b/pkgs/tools/security/clamav/sample-configuration-file-install-location.patch
@@ -0,0 +1,29 @@
+diff --git a/etc/CMakeLists.txt b/etc/CMakeLists.txt
+index 826fff1..3cefc34 100644
+--- a/etc/CMakeLists.txt
++++ b/etc/CMakeLists.txt
+@@ -6,14 +6,14 @@ install(
+     FILES
+         ${CMAKE_CURRENT_SOURCE_DIR}/clamd.conf.sample
+     DESTINATION
+-        ${APP_CONFIG_DIRECTORY}
++        ${CMAKE_INSTALL_PREFIX}/${APP_CONFIG_DIRECTORY}
+     COMPONENT programs)
+ 
+ install(
+     FILES
+         ${CMAKE_CURRENT_SOURCE_DIR}/freshclam.conf.sample
+     DESTINATION
+-        ${APP_CONFIG_DIRECTORY}
++        ${CMAKE_INSTALL_PREFIX}/${APP_CONFIG_DIRECTORY}
+     COMPONENT programs)
+ 
+ if(ENABLE_MILTER)
+@@ -21,6 +21,6 @@ if(ENABLE_MILTER)
+         FILES
+             ${CMAKE_CURRENT_SOURCE_DIR}/clamav-milter.conf.sample
+         DESTINATION
+-            ${APP_CONFIG_DIRECTORY}
++            ${CMAKE_INSTALL_PREFIX}/${APP_CONFIG_DIRECTORY}
+         COMPONENT programs)
+ endif()
diff --git a/pkgs/tools/security/clamav/use-non-existent-file-with-proper-permissions.patch b/pkgs/tools/security/clamav/use-non-existent-file-with-proper-permissions.patch
new file mode 100644
index 000000000000..0cbc3cb6583d
--- /dev/null
+++ b/pkgs/tools/security/clamav/use-non-existent-file-with-proper-permissions.patch
@@ -0,0 +1,13 @@
+diff --git a/unit_tests/check_clamd.c b/unit_tests/check_clamd.c
+index 2f526709a..df67c36ed 100644
+--- a/unit_tests/check_clamd.c
++++ b/unit_tests/check_clamd.c
+@@ -144,7 +144,7 @@ static void conn_teardown(void)
+ #define CLEANREPLY CLEANFILE ": OK"
+ #define UNKNOWN_REPLY "UNKNOWN COMMAND"
+ 
+-#define NONEXISTENT PATHSEP "nonexistentfilename"
++#define NONEXISTENT PATHSEP "tmp" PATHSEP "nonexistentfilename"
+ 
+ #define NONEXISTENT_REPLY NONEXISTENT ": File path check failure: No such file or directory. ERROR"
+ 
