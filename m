From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mysql-workbench: move to pkgs/by-name
Date: Wed, 25 Sep 2024 23:16:32 +0000
Message-ID: <344547.patch.7b250aa2d25e@nixpkgs.nixlore.dev>
In-Reply-To: <344547@nixpkgs.nixlore.dev>
References: <344547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344547/commits/7b250aa2d25e658ca0a2a368a210a567722428b9
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/mysql-workbench/default.nix          | 203 -----------------
 .../dont-search-for-antlr-jar.patch           |  30 ---
 .../misc/mysql-workbench/fix-swig-build.patch |  12 -
 .../misc/mysql-workbench/hardcode-paths.patch | 207 ------------------
 .../dont-search-for-antlr-jar.patch           |  30 +++
 .../my/mysql-workbench/fix-swig-build.patch   |  12 +
 .../my/mysql-workbench/hardcode-paths.patch   | 207 ++++++++++++++++++
 pkgs/by-name/my/mysql-workbench/package.nix   | 203 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +-
 9 files changed, 453 insertions(+), 453 deletions(-)
 delete mode 100644 pkgs/applications/misc/mysql-workbench/default.nix
 delete mode 100644 pkgs/applications/misc/mysql-workbench/dont-search-for-antlr-jar.patch
 delete mode 100644 pkgs/applications/misc/mysql-workbench/fix-swig-build.patch
 delete mode 100644 pkgs/applications/misc/mysql-workbench/hardcode-paths.patch
 create mode 100644 pkgs/by-name/my/mysql-workbench/dont-search-for-antlr-jar.patch
 create mode 100644 pkgs/by-name/my/mysql-workbench/fix-swig-build.patch
 create mode 100644 pkgs/by-name/my/mysql-workbench/hardcode-paths.patch
 create mode 100644 pkgs/by-name/my/mysql-workbench/package.nix

diff --git a/pkgs/applications/misc/mysql-workbench/default.nix b/pkgs/applications/misc/mysql-workbench/default.nix
deleted file mode 100644
index bc33c7259c45..000000000000
--- a/pkgs/applications/misc/mysql-workbench/default.nix
+++ /dev/null
@@ -1,203 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  replaceVars,
-  cmake,
-  ninja,
-  pkg-config,
-  glibc,
-  gtk3,
-  gtkmm3,
-  pcre,
-  swig,
-  antlr4_12,
-  sudo,
-  mysql,
-  libxml2,
-  libmysqlconnectorcpp,
-  vsqlite,
-  gdal,
-  libiodbc,
-  libpthreadstubs,
-  libXdmcp,
-  libuuid,
-  libzip,
-  libsecret,
-  libssh,
-  python3,
-  jre,
-  boost,
-  libsigcxx,
-  libX11,
-  openssl,
-  rapidjson,
-  proj,
-  cairo,
-  libxkbcommon,
-  libepoxy,
-  wrapGAppsHook3,
-  at-spi2-core,
-  dbus,
-  bash,
-  coreutils,
-  zstd,
-}:
-
-let
-  inherit (python3.pkgs) paramiko pycairo pyodbc;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mysql-workbench";
-  version = "8.0.38";
-
-  src = fetchurl {
-    url = "https://cdn.mysql.com/Downloads/MySQLGUITools/mysql-workbench-community-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-W2RsA2hIRUaNRK0Q5pN1YODbEiw6HE3cfeisPdUcYPY=";
-  };
-
-  patches = [
-    (replaceVars ./hardcode-paths.patch {
-      catchsegv = "${glibc.bin}/bin/catchsegv";
-      bash = "${bash}/bin/bash";
-      cp = "${coreutils}/bin/cp";
-      dd = "${coreutils}/bin/dd";
-      ls = "${coreutils}/bin/ls";
-      mkdir = "${coreutils}/bin/mkdir";
-      nohup = "${coreutils}/bin/nohup";
-      rm = "${coreutils}/bin/rm";
-      rmdir = "${coreutils}/bin/rmdir";
-      stat = "${coreutils}/bin/stat";
-      sudo = "${sudo}/bin/sudo";
-    })
-
-    # Fix swig not being able to find headers
-    # https://github.com/NixOS/nixpkgs/pull/82362#issuecomment-597948461
-    (replaceVars ./fix-swig-build.patch {
-      cairoDev = "${cairo.dev}";
-    })
-
-    # Don't try to override the ANTLR_JAR_PATH specified in cmakeFlags
-    ./dont-search-for-antlr-jar.patch
-  ];
-
-  postPatch = ''
-    # For some reason CMakeCache.txt is part of source code, remove it
-    rm -f build/CMakeCache.txt
-
-    patchShebangs tools/get_wb_version.sh
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-    jre
-    swig
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk3
-    gtkmm3
-    libX11
-    antlr4_12.runtime.cpp
-    python3
-    mysql
-    (libxml2.override { enableHttp = true; })
-    libmysqlconnectorcpp
-    vsqlite
-    gdal
-    boost
-    libssh
-    openssl
-    rapidjson
-    libiodbc
-    pcre
-    cairo
-    libuuid
-    libzip
-    libsecret
-    libsigcxx
-    proj
-
-    # python dependencies:
-    paramiko
-    pycairo
-    pyodbc
-    # TODO: package sqlanydb and add it here
-
-    # transitive dependencies:
-    libpthreadstubs
-    libXdmcp
-    libxkbcommon
-    libepoxy
-    at-spi2-core
-    dbus
-    zstd
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString (
-    [
-      # error: 'OGRErr OGRSpatialReference::importFromWkt(char**)' is deprecated
-      "-Wno-error=deprecated-declarations"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isAarch64 [
-      # error: narrowing conversion of '-1' from 'int' to 'char'
-      "-Wno-error=narrowing"
-    ]
-    ++ lib.optionals (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "12") [
-      # Needed with GCC 12 but problematic with some old GCCs
-      "-Wno-error=maybe-uninitialized"
-    ]
-  );
-
-  cmakeFlags = [
-    "-DMySQL_CONFIG_PATH=${mysql}/bin/mysql_config"
-    "-DIODBC_CONFIG_PATH=${libiodbc}/bin/iodbc-config"
-    # mysql-workbench 8.0.21 depends on libmysqlconnectorcpp 1.1.8.
-    # Newer versions of connector still provide the legacy library when enabled
-    # but the headers are in a different location.
-    "-DANTLR_JAR_PATH=${antlr4_12.jarLocation}"
-    "-DMySQLCppConn_INCLUDE_DIR=${libmysqlconnectorcpp}/include/jdbc"
-  ];
-
-  # There is already an executable and a wrapper in bindir
-  # No need to wrap both
-  dontWrapGApps = true;
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix PATH : "${python3}/bin"
-      --prefix PROJSO : "${proj}/lib/libproj.so"
-      --set PYTHONPATH $PYTHONPATH
-    )
-  '';
-
-  # Let’s wrap the programs not ending with bin
-  # until https://bugs.mysql.com/bug.php?id=91948 is fixed
-  postFixup = ''
-    find -L "$out/bin" -type f -executable -print0 \
-      | while IFS= read -r -d ''' file; do
-      if [[ "''${file}" != *-bin ]]; then
-        echo "Wrapping program $file"
-        wrapGApp "$file"
-      fi
-    done
-  '';
-
-  meta = {
-    description = "Visual MySQL database modeling, administration and querying tool";
-    longDescription = ''
-      MySQL Workbench is a modeling tool that allows you to design
-      and generate MySQL databases graphically. It also has administration
-      and query development modules where you can manage MySQL server instances
-      and execute SQL queries.
-    '';
-    homepage = "http://wb.mysql.com/";
-    license = lib.licenses.gpl2Only;
-    mainProgram = "mysql-workbench";
-    maintainers = with lib.maintainers; [ tomasajt ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/applications/misc/mysql-workbench/dont-search-for-antlr-jar.patch b/pkgs/applications/misc/mysql-workbench/dont-search-for-antlr-jar.patch
deleted file mode 100644
index 80e4a7620173..000000000000
--- a/pkgs/applications/misc/mysql-workbench/dont-search-for-antlr-jar.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index b7320bb..d7169da 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -143,25 +143,6 @@ check_function_exists (strtoull HAVE_STRTOULL)
- check_function_exists (strtoimax HAVE_STRTOIMAX)
- check_function_exists (strtoumax HAVE_STRTOUMAX)
- 
--set(ANTLR_JAR_FILENAME "antlr-4.11.1-complete.jar")
--get_filename_component(SOURCE_PARENT_DIR ${CMAKE_SOURCE_DIR} DIRECTORY)
--set(LINUX_RES_BIN_DIR ${SOURCE_PARENT_DIR}/linux-res/bin)
--message("WITH_ANTLR_JAR: ${WITH_ANTLR_JAR}")
--if(WITH_ANTLR_JAR)
--  get_filename_component(ANTLR_JAR_USER_DIR ${WITH_ANTLR_JAR} DIRECTORY)
--  find_path(ANTLR_JAR_PATH ${ANTLR_JAR_FILENAME} ${LINUX_RES_BIN_DIR} ${ANTLR_JAR_USER_DIR})
--else(WITH_ANTLR_JAR)
--  find_path(ANTLR_JAR_PATH ${ANTLR_JAR_FILENAME} ${LINUX_RES_BIN_DIR})
--endif(WITH_ANTLR_JAR)
--
--if(ANTLR_JAR_PATH AND Java_JAVA_EXECUTABLE) 
--  set(ANTLR_JAR_PATH ${ANTLR_JAR_PATH}/${ANTLR_JAR_FILENAME})
--  message(STATUS "ANTLR jar: " ${ANTLR_JAR_PATH})
--else()
--  message(WARNING ${ANTLR_JAR_FILENAME} " or java runtime wasn't found which is required if you'd like to rebuild Lexer and Parser files")
--endif()
--
--
- if (UNIX)
- 	if (NOT LIB_INSTALL_DIR)
- 		set(LIB_INSTALL_DIR "${CMAKE_INSTALL_PREFIX}/lib")
diff --git a/pkgs/applications/misc/mysql-workbench/fix-swig-build.patch b/pkgs/applications/misc/mysql-workbench/fix-swig-build.patch
deleted file mode 100644
index ace1e5add43f..000000000000
--- a/pkgs/applications/misc/mysql-workbench/fix-swig-build.patch
+++ /dev/null
@@ -1,12 +0,0 @@
---- a/library/forms/swig/CMakeLists.txt
-+++ b/library/forms/swig/CMakeLists.txt
-@@ -57,7 +57,7 @@
- 
- set(CMAKE_SWIG_FLAGS -w312)
- set_source_files_properties(cairo.i PROPERTIES CPLUSPLUS ON)
--set_property(SOURCE cairo.i PROPERTY SWIG_FLAGS -DCAIRO_HAS_PNG_FUNCTIONS=1 -fcompact -DSWIG_PYTHON_LEGACY_BOOL -I/usr/include)
-+set_property(SOURCE cairo.i PROPERTY SWIG_FLAGS -DCAIRO_HAS_PNG_FUNCTIONS=1 -fcompact -DSWIG_PYTHON_LEGACY_BOOL -I@cairoDev@/include)
- if(CMAKE_VERSION VERSION_LESS 3.8)
-   swig_add_module(cairo python cairo.i)
- else()
-
diff --git a/pkgs/applications/misc/mysql-workbench/hardcode-paths.patch b/pkgs/applications/misc/mysql-workbench/hardcode-paths.patch
deleted file mode 100644
index 8f7b317fb6ca..000000000000
--- a/pkgs/applications/misc/mysql-workbench/hardcode-paths.patch
+++ /dev/null
@@ -1,207 +0,0 @@
-diff --git a/frontend/linux/workbench/mysql-workbench.in b/frontend/linux/workbench/mysql-workbench.in
-index cbecde4..ea5d3cc 100755
---- a/frontend/linux/workbench/mysql-workbench.in
-+++ b/frontend/linux/workbench/mysql-workbench.in
-@@ -100,8 +100,8 @@ fi
- if test "$WB_DEBUG" != ""; then
-   $WB_DEBUG $MWB_BINARIES_DIR/mysql-workbench-bin "$@"
- else
--  if type -p catchsegv > /dev/null; then
--  catchsegv $MWB_BINARIES_DIR/mysql-workbench-bin "$@"
-+  if type -p @catchsegv@ > /dev/null; then
-+  @catchsegv@ $MWB_BINARIES_DIR/mysql-workbench-bin "$@"
-   else
-   $MWB_BINARIES_DIR/mysql-workbench-bin "$@"
-   fi
-diff --git a/plugins/migration/frontend/migration_bulk_copy_data.py b/plugins/migration/frontend/migration_bulk_copy_data.py
-index da6aa9f..9f4fe78 100644
---- a/plugins/migration/frontend/migration_bulk_copy_data.py
-+++ b/plugins/migration/frontend/migration_bulk_copy_data.py
-@@ -111,7 +111,7 @@ class ImportScriptLinux(ImportScript):
-         return 'sh'
- 
-     def generate_import_script(self, connection_args, path_to_file, schema_name):
--        output = ['#!/bin/bash']
-+        output = ['#!/usr/bin/env bash']
-         output.append(r'MYPATH=\`pwd\`')
-         
-         output.append(r'if [ -f \$MYPATH/%s ] ; then' % self.error_log_name)
-@@ -165,7 +165,7 @@ class ImportScriptDarwin(ImportScript):
-         return 'sh'
- 
-     def generate_import_script(self, connection_args, path_to_file, schema_name):
--        output = ['#!/bin/bash']
-+        output = ['#!/usr/bin/env bash']
-         output.append(r'MYPATH=\`pwd\`')
-         
-         output.append(r'if [ -f \$MYPATH/%s ] ; then' % self.error_log_name)
-@@ -418,7 +418,7 @@ class DataCopyScriptLinux(DataCopyScript):
-     
-         with open(script_path, 'w+') as f:
-             os.chmod(script_path, 0o700)
--            f.write('#!/bin/bash\n\n')
-+            f.write('#!/usr/bin/env bash\n\n')
-             f.write('MYPATH=`pwd`\n')
-             
-             f.write("arg_source_password=\"<put source password here>\"\n")
-@@ -522,7 +522,7 @@ class DataCopyScriptDarwin(DataCopyScript):
-     
-         with open(script_path, 'w+') as f:
-             os.chmod(script_path, 0o700)
--            f.write('#!/bin/bash\n\n')
-+            f.write('#!/usr/bin/env bash\n\n')
-             f.write('MYPATH=`pwd`\n')
-             
-             f.write("arg_source_password=\"<put source password here>\"\n")
-diff --git a/plugins/wb.admin/backend/wb_server_control.py b/plugins/wb.admin/backend/wb_server_control.py
-index 353f461..f7daa9e 100644
---- a/plugins/wb.admin/backend/wb_server_control.py
-+++ b/plugins/wb.admin/backend/wb_server_control.py
-@@ -40,7 +40,7 @@ import re
- 
- UnixVariant = {
-     "" : {
--        'sudo_command' : "/usr/bin/sudo -k -S -p EnterPasswordHere ",
-+        'sudo_command' : "@sudo@ -k -S -p EnterPasswordHere ",
-     }
- }
- 
-diff --git a/plugins/wb.admin/backend/wb_server_management.py b/plugins/wb.admin/backend/wb_server_management.py
-index 40ed515..00da327 100644
---- a/plugins/wb.admin/backend/wb_server_management.py
-+++ b/plugins/wb.admin/backend/wb_server_management.py
-@@ -41,7 +41,7 @@ default_sudo_prefix = ''
- 
- def reset_sudo_prefix():
-     global default_sudo_prefix
--    default_sudo_prefix       = '/usr/bin/sudo -k -S -p EnterPasswordHere'
-+    default_sudo_prefix       = '@sudo@ -k -S -p EnterPasswordHere'
- 
- reset_sudo_prefix()
- 
-@@ -101,7 +101,7 @@ def wrap_for_sudo(command, sudo_prefix, as_user = Users.ADMIN, to_spawn = False)
- 
-     if to_spawn:
-         command += ' &'
--        sudo_prefix += ' /usr/bin/nohup'
-+        sudo_prefix += ' @nohup@'
-       
-     # If as_user is the CURRENT then there's no need to sudo
-     if as_user != Users.CURRENT:
-@@ -112,7 +112,7 @@ def wrap_for_sudo(command, sudo_prefix, as_user = Users.ADMIN, to_spawn = False)
-         if '/bin/sh' in sudo_prefix or '/bin/bash' in sudo_prefix:
-             command = "LANG=C " + sudo_prefix + " \"" + command.replace('\\', '\\\\').replace('"', r'\"').replace('$','\\$') + "\""
-         else:
--            command = "LANG=C " + sudo_prefix + " /bin/bash -c \"" + command.replace('\\', '\\\\').replace('"', r'\"').replace('$','\\$') + "\""
-+            command = "LANG=C " + sudo_prefix + " @bash@ -c \"" + command.replace('\\', '\\\\').replace('"', r'\"').replace('$','\\$') + "\""
- 
-     return command
- 
-@@ -879,9 +879,9 @@ class FileOpsLinuxBase(object):
-     @useAbsPath("path")
-     def get_file_owner(self, path, as_user = Users.CURRENT, user_password = None):
-         if self.target_os == wbaOS.linux:
--          command = 'LC_ALL=C stat -c %U '
-+          command = 'LC_ALL=C @stat@ -c %U '
-         else:
--          command = 'LC_ALL=C /usr/bin/stat -f "%Su" '
-+          command = 'LC_ALL=C @stat@ -f "%Su" '
-       
-         output = io.StringIO()
-         command = command + quote_path(path)
-@@ -905,9 +905,9 @@ class FileOpsLinuxBase(object):
-             if as_user == Users.CURRENT:
-                 raise PermissionDeniedError("Cannot set owner of directory %s" % path)        
-             else:
--                command = "/bin/mkdir %s && chown %s %s" % (quote_path(path), with_owner, quote_path(path))
-+                command = "@mkdir@ %s && chown %s %s" % (quote_path(path), with_owner, quote_path(path))
-         else:
--            command = "/bin/mkdir %s" % (quote_path(path))
-+            command = "@mkdir@ %s" % (quote_path(path))
-             
-         res = self.process_ops.exec_cmd(command,
-                                         as_user   = as_user,
-@@ -936,7 +936,7 @@ class FileOpsLinuxBase(object):
-     @useAbsPath("path")
-     def remove_directory(self, path, as_user = Users.CURRENT, user_password = None):
-         output = io.StringIO()
--        res = self.process_ops.exec_cmd('/bin/rmdir ' + quote_path(path),
-+        res = self.process_ops.exec_cmd('@rmdir@ ' + quote_path(path),
-                                         as_user   = as_user,
-                                         user_password = user_password,
-                                         output_handler = output.write,
-@@ -949,7 +949,7 @@ class FileOpsLinuxBase(object):
-     @useAbsPath("path")
-     def remove_directory_recursive(self, path, as_user = Users.CURRENT, user_password = None):
-         output = io.StringIO()
--        res = self.process_ops.exec_cmd('/bin/rm -R ' + quote_path(path),
-+        res = self.process_ops.exec_cmd('@rm@ -R ' + quote_path(path),
-                                         as_user   = as_user,
-                                         user_password = user_password,
-                                         output_handler = output.write,
-@@ -962,7 +962,7 @@ class FileOpsLinuxBase(object):
-     @useAbsPath("path")
-     def delete_file(self, path, as_user = Users.CURRENT, user_password = None):
-         output = io.StringIO()
--        res = self.process_ops.exec_cmd("/bin/rm " + quote_path(path),
-+        res = self.process_ops.exec_cmd("@rm@ " + quote_path(path),
-                                         as_user   = as_user,
-                                         user_password = user_password,
-                                         output_handler = output.write,
-@@ -1010,7 +1010,7 @@ class FileOpsLinuxBase(object):
-     def _copy_file(self, source, dest, as_user = Users.CURRENT, user_password = None):
-         output = io.StringIO()
-         
--        res = self.process_ops.exec_cmd("LC_ALL=C /bin/cp " + quote_path(source) + " " + quote_path(dest),
-+        res = self.process_ops.exec_cmd("LC_ALL=C @cp@ " + quote_path(source) + " " + quote_path(dest),
-                       as_user   = as_user,
-                       user_password = user_password,
-                       output_handler = output.write,
-@@ -1086,9 +1086,9 @@ class FileOpsLinuxBase(object):
-             # for ls -l, the output format changes depending on stdout being a terminal or not
-             # since both cases are possible, we need to handle both at the same time (1st line being total <nnnn> or not)
-             # the good news is that if the line is there, then it will always start with total, regardless of the locale
--            command = 'LC_ALL=C /bin/ls -l -p %s' % quote_path(path)
-+            command = 'LC_ALL=C @ls@ -l -p %s' % quote_path(path)
-         else:
--            command = 'LC_ALL=C /bin/ls -1 -p %s' % quote_path(path)
-+            command = 'LC_ALL=C @ls@ -1 -p %s' % quote_path(path)
-             
-         output = io.StringIO()
-         res = self.process_ops.exec_cmd(command,
-@@ -2164,9 +2164,9 @@ class SudoTailInputFile(object):
-     def get_range(self, start, end):
-         f = io.StringIO()
-         if not self._need_sudo:
--            ret = self.server_helper.execute_command("/bin/dd if=%s ibs=1 skip=%i count=%i 2> /dev/null" % (quote_path(self.path), start, end-start), as_user = Users.CURRENT, user_password=None, output_handler=f.write)
-+            ret = self.server_helper.execute_command("@dd@ if=%s ibs=1 skip=%i count=%i 2> /dev/null" % (quote_path(self.path), start, end-start), as_user = Users.CURRENT, user_password=None, output_handler=f.write)
-         else:
--            ret = self.server_helper.execute_command("/bin/dd if=%s ibs=1 skip=%i count=%i 2> /dev/null" % (quote_path(self.path), start, end-start), as_user = Users.ADMIN, user_password=self.get_password, output_handler=f.write)
-+            ret = self.server_helper.execute_command("@dd@ if=%s ibs=1 skip=%i count=%i 2> /dev/null" % (quote_path(self.path), start, end-start), as_user = Users.ADMIN, user_password=self.get_password, output_handler=f.write)
- 
-         if ret != 0:
-             raise RuntimeError("Could not get data from file %s" % self.path)
-@@ -2174,9 +2174,9 @@ class SudoTailInputFile(object):
- 
-     def read_task(self, offset, file):
-         if not self._need_sudo:
--            self.server_helper.execute_command("/bin/dd if=%s ibs=1 skip=%i 2> /dev/null" % (quote_path(self.path), offset), as_user = Users.CURRENT, user_password=None, output_handler=file.write)
-+            self.server_helper.execute_command("@dd@ if=%s ibs=1 skip=%i 2> /dev/null" % (quote_path(self.path), offset), as_user = Users.CURRENT, user_password=None, output_handler=file.write)
-         else:
--            self.server_helper.execute_command("/bin/dd if=%s ibs=1 skip=%i 2> /dev/null" % (quote_path(self.path), offset), as_user = Users.ADMIN, user_password=self.get_password, output_handler=file.write)
-+            self.server_helper.execute_command("@dd@ if=%s ibs=1 skip=%i 2> /dev/null" % (quote_path(self.path), offset), as_user = Users.ADMIN, user_password=self.get_password, output_handler=file.write)
-         # this will signal the reader end that there's no more data
-         file.close()
- 
-@@ -2203,9 +2203,9 @@ class SudoTailInputFile(object):
-         self._pos = offset
-         f = io.StringIO()
-         if not self._need_sudo:
--            self.server_helper.execute_command("/bin/dd if=%s ibs=1 skip=%i 2> /dev/null" % (quote_path(self.path), offset), as_user = Users.CURRENT, user_password=None, output_handler=f.write)
-+            self.server_helper.execute_command("@dd@ if=%s ibs=1 skip=%i 2> /dev/null" % (quote_path(self.path), offset), as_user = Users.CURRENT, user_password=None, output_handler=f.write)
-         else:
--            self.server_helper.execute_command("/bin/dd if=%s ibs=1 skip=%i 2> /dev/null" % (quote_path(self.path), offset), as_user = Users.ADMIN, user_password=self._password, output_handler=f.write)
-+            self.server_helper.execute_command("@dd@ if=%s ibs=1 skip=%i 2> /dev/null" % (quote_path(self.path), offset), as_user = Users.ADMIN, user_password=self._password, output_handler=f.write)
-         self.data = f
-         self.data.seek(0)
-         if self.skip_first_newline:
diff --git a/pkgs/by-name/my/mysql-workbench/dont-search-for-antlr-jar.patch b/pkgs/by-name/my/mysql-workbench/dont-search-for-antlr-jar.patch
new file mode 100644
index 000000000000..80e4a7620173
--- /dev/null
+++ b/pkgs/by-name/my/mysql-workbench/dont-search-for-antlr-jar.patch
@@ -0,0 +1,30 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index b7320bb..d7169da 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -143,25 +143,6 @@ check_function_exists (strtoull HAVE_STRTOULL)
+ check_function_exists (strtoimax HAVE_STRTOIMAX)
+ check_function_exists (strtoumax HAVE_STRTOUMAX)
+ 
+-set(ANTLR_JAR_FILENAME "antlr-4.11.1-complete.jar")
+-get_filename_component(SOURCE_PARENT_DIR ${CMAKE_SOURCE_DIR} DIRECTORY)
+-set(LINUX_RES_BIN_DIR ${SOURCE_PARENT_DIR}/linux-res/bin)
+-message("WITH_ANTLR_JAR: ${WITH_ANTLR_JAR}")
+-if(WITH_ANTLR_JAR)
+-  get_filename_component(ANTLR_JAR_USER_DIR ${WITH_ANTLR_JAR} DIRECTORY)
+-  find_path(ANTLR_JAR_PATH ${ANTLR_JAR_FILENAME} ${LINUX_RES_BIN_DIR} ${ANTLR_JAR_USER_DIR})
+-else(WITH_ANTLR_JAR)
+-  find_path(ANTLR_JAR_PATH ${ANTLR_JAR_FILENAME} ${LINUX_RES_BIN_DIR})
+-endif(WITH_ANTLR_JAR)
+-
+-if(ANTLR_JAR_PATH AND Java_JAVA_EXECUTABLE) 
+-  set(ANTLR_JAR_PATH ${ANTLR_JAR_PATH}/${ANTLR_JAR_FILENAME})
+-  message(STATUS "ANTLR jar: " ${ANTLR_JAR_PATH})
+-else()
+-  message(WARNING ${ANTLR_JAR_FILENAME} " or java runtime wasn't found which is required if you'd like to rebuild Lexer and Parser files")
+-endif()
+-
+-
+ if (UNIX)
+ 	if (NOT LIB_INSTALL_DIR)
+ 		set(LIB_INSTALL_DIR "${CMAKE_INSTALL_PREFIX}/lib")
diff --git a/pkgs/by-name/my/mysql-workbench/fix-swig-build.patch b/pkgs/by-name/my/mysql-workbench/fix-swig-build.patch
new file mode 100644
index 000000000000..ace1e5add43f
--- /dev/null
+++ b/pkgs/by-name/my/mysql-workbench/fix-swig-build.patch
@@ -0,0 +1,12 @@
+--- a/library/forms/swig/CMakeLists.txt
++++ b/library/forms/swig/CMakeLists.txt
+@@ -57,7 +57,7 @@
+ 
+ set(CMAKE_SWIG_FLAGS -w312)
+ set_source_files_properties(cairo.i PROPERTIES CPLUSPLUS ON)
+-set_property(SOURCE cairo.i PROPERTY SWIG_FLAGS -DCAIRO_HAS_PNG_FUNCTIONS=1 -fcompact -DSWIG_PYTHON_LEGACY_BOOL -I/usr/include)
++set_property(SOURCE cairo.i PROPERTY SWIG_FLAGS -DCAIRO_HAS_PNG_FUNCTIONS=1 -fcompact -DSWIG_PYTHON_LEGACY_BOOL -I@cairoDev@/include)
+ if(CMAKE_VERSION VERSION_LESS 3.8)
+   swig_add_module(cairo python cairo.i)
+ else()
+
diff --git a/pkgs/by-name/my/mysql-workbench/hardcode-paths.patch b/pkgs/by-name/my/mysql-workbench/hardcode-paths.patch
new file mode 100644
index 000000000000..8f7b317fb6ca
--- /dev/null
+++ b/pkgs/by-name/my/mysql-workbench/hardcode-paths.patch
@@ -0,0 +1,207 @@
+diff --git a/frontend/linux/workbench/mysql-workbench.in b/frontend/linux/workbench/mysql-workbench.in
+index cbecde4..ea5d3cc 100755
+--- a/frontend/linux/workbench/mysql-workbench.in
++++ b/frontend/linux/workbench/mysql-workbench.in
+@@ -100,8 +100,8 @@ fi
+ if test "$WB_DEBUG" != ""; then
+   $WB_DEBUG $MWB_BINARIES_DIR/mysql-workbench-bin "$@"
+ else
+-  if type -p catchsegv > /dev/null; then
+-  catchsegv $MWB_BINARIES_DIR/mysql-workbench-bin "$@"
++  if type -p @catchsegv@ > /dev/null; then
++  @catchsegv@ $MWB_BINARIES_DIR/mysql-workbench-bin "$@"
+   else
+   $MWB_BINARIES_DIR/mysql-workbench-bin "$@"
+   fi
+diff --git a/plugins/migration/frontend/migration_bulk_copy_data.py b/plugins/migration/frontend/migration_bulk_copy_data.py
+index da6aa9f..9f4fe78 100644
+--- a/plugins/migration/frontend/migration_bulk_copy_data.py
++++ b/plugins/migration/frontend/migration_bulk_copy_data.py
+@@ -111,7 +111,7 @@ class ImportScriptLinux(ImportScript):
+         return 'sh'
+ 
+     def generate_import_script(self, connection_args, path_to_file, schema_name):
+-        output = ['#!/bin/bash']
++        output = ['#!/usr/bin/env bash']
+         output.append(r'MYPATH=\`pwd\`')
+         
+         output.append(r'if [ -f \$MYPATH/%s ] ; then' % self.error_log_name)
+@@ -165,7 +165,7 @@ class ImportScriptDarwin(ImportScript):
+         return 'sh'
+ 
+     def generate_import_script(self, connection_args, path_to_file, schema_name):
+-        output = ['#!/bin/bash']
++        output = ['#!/usr/bin/env bash']
+         output.append(r'MYPATH=\`pwd\`')
+         
+         output.append(r'if [ -f \$MYPATH/%s ] ; then' % self.error_log_name)
+@@ -418,7 +418,7 @@ class DataCopyScriptLinux(DataCopyScript):
+     
+         with open(script_path, 'w+') as f:
+             os.chmod(script_path, 0o700)
+-            f.write('#!/bin/bash\n\n')
++            f.write('#!/usr/bin/env bash\n\n')
+             f.write('MYPATH=`pwd`\n')
+             
+             f.write("arg_source_password=\"<put source password here>\"\n")
+@@ -522,7 +522,7 @@ class DataCopyScriptDarwin(DataCopyScript):
+     
+         with open(script_path, 'w+') as f:
+             os.chmod(script_path, 0o700)
+-            f.write('#!/bin/bash\n\n')
++            f.write('#!/usr/bin/env bash\n\n')
+             f.write('MYPATH=`pwd`\n')
+             
+             f.write("arg_source_password=\"<put source password here>\"\n")
+diff --git a/plugins/wb.admin/backend/wb_server_control.py b/plugins/wb.admin/backend/wb_server_control.py
+index 353f461..f7daa9e 100644
+--- a/plugins/wb.admin/backend/wb_server_control.py
++++ b/plugins/wb.admin/backend/wb_server_control.py
+@@ -40,7 +40,7 @@ import re
+ 
+ UnixVariant = {
+     "" : {
+-        'sudo_command' : "/usr/bin/sudo -k -S -p EnterPasswordHere ",
++        'sudo_command' : "@sudo@ -k -S -p EnterPasswordHere ",
+     }
+ }
+ 
+diff --git a/plugins/wb.admin/backend/wb_server_management.py b/plugins/wb.admin/backend/wb_server_management.py
+index 40ed515..00da327 100644
+--- a/plugins/wb.admin/backend/wb_server_management.py
++++ b/plugins/wb.admin/backend/wb_server_management.py
+@@ -41,7 +41,7 @@ default_sudo_prefix = ''
+ 
+ def reset_sudo_prefix():
+     global default_sudo_prefix
+-    default_sudo_prefix       = '/usr/bin/sudo -k -S -p EnterPasswordHere'
++    default_sudo_prefix       = '@sudo@ -k -S -p EnterPasswordHere'
+ 
+ reset_sudo_prefix()
+ 
+@@ -101,7 +101,7 @@ def wrap_for_sudo(command, sudo_prefix, as_user = Users.ADMIN, to_spawn = False)
+ 
+     if to_spawn:
+         command += ' &'
+-        sudo_prefix += ' /usr/bin/nohup'
++        sudo_prefix += ' @nohup@'
+       
+     # If as_user is the CURRENT then there's no need to sudo
+     if as_user != Users.CURRENT:
+@@ -112,7 +112,7 @@ def wrap_for_sudo(command, sudo_prefix, as_user = Users.ADMIN, to_spawn = False)
+         if '/bin/sh' in sudo_prefix or '/bin/bash' in sudo_prefix:
+             command = "LANG=C " + sudo_prefix + " \"" + command.replace('\\', '\\\\').replace('"', r'\"').replace('$','\\$') + "\""
+         else:
+-            command = "LANG=C " + sudo_prefix + " /bin/bash -c \"" + command.replace('\\', '\\\\').replace('"', r'\"').replace('$','\\$') + "\""
++            command = "LANG=C " + sudo_prefix + " @bash@ -c \"" + command.replace('\\', '\\\\').replace('"', r'\"').replace('$','\\$') + "\""
+ 
+     return command
+ 
+@@ -879,9 +879,9 @@ class FileOpsLinuxBase(object):
+     @useAbsPath("path")
+     def get_file_owner(self, path, as_user = Users.CURRENT, user_password = None):
+         if self.target_os == wbaOS.linux:
+-          command = 'LC_ALL=C stat -c %U '
++          command = 'LC_ALL=C @stat@ -c %U '
+         else:
+-          command = 'LC_ALL=C /usr/bin/stat -f "%Su" '
++          command = 'LC_ALL=C @stat@ -f "%Su" '
+       
+         output = io.StringIO()
+         command = command + quote_path(path)
+@@ -905,9 +905,9 @@ class FileOpsLinuxBase(object):
+             if as_user == Users.CURRENT:
+                 raise PermissionDeniedError("Cannot set owner of directory %s" % path)        
+             else:
+-                command = "/bin/mkdir %s && chown %s %s" % (quote_path(path), with_owner, quote_path(path))
++                command = "@mkdir@ %s && chown %s %s" % (quote_path(path), with_owner, quote_path(path))
+         else:
+-            command = "/bin/mkdir %s" % (quote_path(path))
++            command = "@mkdir@ %s" % (quote_path(path))
+             
+         res = self.process_ops.exec_cmd(command,
+                                         as_user   = as_user,
+@@ -936,7 +936,7 @@ class FileOpsLinuxBase(object):
+     @useAbsPath("path")
+     def remove_directory(self, path, as_user = Users.CURRENT, user_password = None):
+         output = io.StringIO()
+-        res = self.process_ops.exec_cmd('/bin/rmdir ' + quote_path(path),
++        res = self.process_ops.exec_cmd('@rmdir@ ' + quote_path(path),
+                                         as_user   = as_user,
+                                         user_password = user_password,
+                                         output_handler = output.write,
+@@ -949,7 +949,7 @@ class FileOpsLinuxBase(object):
+     @useAbsPath("path")
+     def remove_directory_recursive(self, path, as_user = Users.CURRENT, user_password = None):
+         output = io.StringIO()
+-        res = self.process_ops.exec_cmd('/bin/rm -R ' + quote_path(path),
++        res = self.process_ops.exec_cmd('@rm@ -R ' + quote_path(path),
+                                         as_user   = as_user,
+                                         user_password = user_password,
+                                         output_handler = output.write,
+@@ -962,7 +962,7 @@ class FileOpsLinuxBase(object):
+     @useAbsPath("path")
+     def delete_file(self, path, as_user = Users.CURRENT, user_password = None):
+         output = io.StringIO()
+-        res = self.process_ops.exec_cmd("/bin/rm " + quote_path(path),
++        res = self.process_ops.exec_cmd("@rm@ " + quote_path(path),
+                                         as_user   = as_user,
+                                         user_password = user_password,
+                                         output_handler = output.write,
+@@ -1010,7 +1010,7 @@ class FileOpsLinuxBase(object):
+     def _copy_file(self, source, dest, as_user = Users.CURRENT, user_password = None):
+         output = io.StringIO()
+         
+-        res = self.process_ops.exec_cmd("LC_ALL=C /bin/cp " + quote_path(source) + " " + quote_path(dest),
++        res = self.process_ops.exec_cmd("LC_ALL=C @cp@ " + quote_path(source) + " " + quote_path(dest),
+                       as_user   = as_user,
+                       user_password = user_password,
+                       output_handler = output.write,
+@@ -1086,9 +1086,9 @@ class FileOpsLinuxBase(object):
+             # for ls -l, the output format changes depending on stdout being a terminal or not
+             # since both cases are possible, we need to handle both at the same time (1st line being total <nnnn> or not)
+             # the good news is that if the line is there, then it will always start with total, regardless of the locale
+-            command = 'LC_ALL=C /bin/ls -l -p %s' % quote_path(path)
++            command = 'LC_ALL=C @ls@ -l -p %s' % quote_path(path)
+         else:
+-            command = 'LC_ALL=C /bin/ls -1 -p %s' % quote_path(path)
++            command = 'LC_ALL=C @ls@ -1 -p %s' % quote_path(path)
+             
+         output = io.StringIO()
+         res = self.process_ops.exec_cmd(command,
+@@ -2164,9 +2164,9 @@ class SudoTailInputFile(object):
+     def get_range(self, start, end):
+         f = io.StringIO()
+         if not self._need_sudo:
+-            ret = self.server_helper.execute_command("/bin/dd if=%s ibs=1 skip=%i count=%i 2> /dev/null" % (quote_path(self.path), start, end-start), as_user = Users.CURRENT, user_password=None, output_handler=f.write)
++            ret = self.server_helper.execute_command("@dd@ if=%s ibs=1 skip=%i count=%i 2> /dev/null" % (quote_path(self.path), start, end-start), as_user = Users.CURRENT, user_password=None, output_handler=f.write)
+         else:
+-            ret = self.server_helper.execute_command("/bin/dd if=%s ibs=1 skip=%i count=%i 2> /dev/null" % (quote_path(self.path), start, end-start), as_user = Users.ADMIN, user_password=self.get_password, output_handler=f.write)
++            ret = self.server_helper.execute_command("@dd@ if=%s ibs=1 skip=%i count=%i 2> /dev/null" % (quote_path(self.path), start, end-start), as_user = Users.ADMIN, user_password=self.get_password, output_handler=f.write)
+ 
+         if ret != 0:
+             raise RuntimeError("Could not get data from file %s" % self.path)
+@@ -2174,9 +2174,9 @@ class SudoTailInputFile(object):
+ 
+     def read_task(self, offset, file):
+         if not self._need_sudo:
+-            self.server_helper.execute_command("/bin/dd if=%s ibs=1 skip=%i 2> /dev/null" % (quote_path(self.path), offset), as_user = Users.CURRENT, user_password=None, output_handler=file.write)
++            self.server_helper.execute_command("@dd@ if=%s ibs=1 skip=%i 2> /dev/null" % (quote_path(self.path), offset), as_user = Users.CURRENT, user_password=None, output_handler=file.write)
+         else:
+-            self.server_helper.execute_command("/bin/dd if=%s ibs=1 skip=%i 2> /dev/null" % (quote_path(self.path), offset), as_user = Users.ADMIN, user_password=self.get_password, output_handler=file.write)
++            self.server_helper.execute_command("@dd@ if=%s ibs=1 skip=%i 2> /dev/null" % (quote_path(self.path), offset), as_user = Users.ADMIN, user_password=self.get_password, output_handler=file.write)
+         # this will signal the reader end that there's no more data
+         file.close()
+ 
+@@ -2203,9 +2203,9 @@ class SudoTailInputFile(object):
+         self._pos = offset
+         f = io.StringIO()
+         if not self._need_sudo:
+-            self.server_helper.execute_command("/bin/dd if=%s ibs=1 skip=%i 2> /dev/null" % (quote_path(self.path), offset), as_user = Users.CURRENT, user_password=None, output_handler=f.write)
++            self.server_helper.execute_command("@dd@ if=%s ibs=1 skip=%i 2> /dev/null" % (quote_path(self.path), offset), as_user = Users.CURRENT, user_password=None, output_handler=f.write)
+         else:
+-            self.server_helper.execute_command("/bin/dd if=%s ibs=1 skip=%i 2> /dev/null" % (quote_path(self.path), offset), as_user = Users.ADMIN, user_password=self._password, output_handler=f.write)
++            self.server_helper.execute_command("@dd@ if=%s ibs=1 skip=%i 2> /dev/null" % (quote_path(self.path), offset), as_user = Users.ADMIN, user_password=self._password, output_handler=f.write)
+         self.data = f
+         self.data.seek(0)
+         if self.skip_first_newline:
diff --git a/pkgs/by-name/my/mysql-workbench/package.nix b/pkgs/by-name/my/mysql-workbench/package.nix
new file mode 100644
index 000000000000..bc33c7259c45
--- /dev/null
+++ b/pkgs/by-name/my/mysql-workbench/package.nix
@@ -0,0 +1,203 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  replaceVars,
+  cmake,
+  ninja,
+  pkg-config,
+  glibc,
+  gtk3,
+  gtkmm3,
+  pcre,
+  swig,
+  antlr4_12,
+  sudo,
+  mysql,
+  libxml2,
+  libmysqlconnectorcpp,
+  vsqlite,
+  gdal,
+  libiodbc,
+  libpthreadstubs,
+  libXdmcp,
+  libuuid,
+  libzip,
+  libsecret,
+  libssh,
+  python3,
+  jre,
+  boost,
+  libsigcxx,
+  libX11,
+  openssl,
+  rapidjson,
+  proj,
+  cairo,
+  libxkbcommon,
+  libepoxy,
+  wrapGAppsHook3,
+  at-spi2-core,
+  dbus,
+  bash,
+  coreutils,
+  zstd,
+}:
+
+let
+  inherit (python3.pkgs) paramiko pycairo pyodbc;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mysql-workbench";
+  version = "8.0.38";
+
+  src = fetchurl {
+    url = "https://cdn.mysql.com/Downloads/MySQLGUITools/mysql-workbench-community-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-W2RsA2hIRUaNRK0Q5pN1YODbEiw6HE3cfeisPdUcYPY=";
+  };
+
+  patches = [
+    (replaceVars ./hardcode-paths.patch {
+      catchsegv = "${glibc.bin}/bin/catchsegv";
+      bash = "${bash}/bin/bash";
+      cp = "${coreutils}/bin/cp";
+      dd = "${coreutils}/bin/dd";
+      ls = "${coreutils}/bin/ls";
+      mkdir = "${coreutils}/bin/mkdir";
+      nohup = "${coreutils}/bin/nohup";
+      rm = "${coreutils}/bin/rm";
+      rmdir = "${coreutils}/bin/rmdir";
+      stat = "${coreutils}/bin/stat";
+      sudo = "${sudo}/bin/sudo";
+    })
+
+    # Fix swig not being able to find headers
+    # https://github.com/NixOS/nixpkgs/pull/82362#issuecomment-597948461
+    (replaceVars ./fix-swig-build.patch {
+      cairoDev = "${cairo.dev}";
+    })
+
+    # Don't try to override the ANTLR_JAR_PATH specified in cmakeFlags
+    ./dont-search-for-antlr-jar.patch
+  ];
+
+  postPatch = ''
+    # For some reason CMakeCache.txt is part of source code, remove it
+    rm -f build/CMakeCache.txt
+
+    patchShebangs tools/get_wb_version.sh
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    jre
+    swig
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    gtkmm3
+    libX11
+    antlr4_12.runtime.cpp
+    python3
+    mysql
+    (libxml2.override { enableHttp = true; })
+    libmysqlconnectorcpp
+    vsqlite
+    gdal
+    boost
+    libssh
+    openssl
+    rapidjson
+    libiodbc
+    pcre
+    cairo
+    libuuid
+    libzip
+    libsecret
+    libsigcxx
+    proj
+
+    # python dependencies:
+    paramiko
+    pycairo
+    pyodbc
+    # TODO: package sqlanydb and add it here
+
+    # transitive dependencies:
+    libpthreadstubs
+    libXdmcp
+    libxkbcommon
+    libepoxy
+    at-spi2-core
+    dbus
+    zstd
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString (
+    [
+      # error: 'OGRErr OGRSpatialReference::importFromWkt(char**)' is deprecated
+      "-Wno-error=deprecated-declarations"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+      # error: narrowing conversion of '-1' from 'int' to 'char'
+      "-Wno-error=narrowing"
+    ]
+    ++ lib.optionals (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "12") [
+      # Needed with GCC 12 but problematic with some old GCCs
+      "-Wno-error=maybe-uninitialized"
+    ]
+  );
+
+  cmakeFlags = [
+    "-DMySQL_CONFIG_PATH=${mysql}/bin/mysql_config"
+    "-DIODBC_CONFIG_PATH=${libiodbc}/bin/iodbc-config"
+    # mysql-workbench 8.0.21 depends on libmysqlconnectorcpp 1.1.8.
+    # Newer versions of connector still provide the legacy library when enabled
+    # but the headers are in a different location.
+    "-DANTLR_JAR_PATH=${antlr4_12.jarLocation}"
+    "-DMySQLCppConn_INCLUDE_DIR=${libmysqlconnectorcpp}/include/jdbc"
+  ];
+
+  # There is already an executable and a wrapper in bindir
+  # No need to wrap both
+  dontWrapGApps = true;
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : "${python3}/bin"
+      --prefix PROJSO : "${proj}/lib/libproj.so"
+      --set PYTHONPATH $PYTHONPATH
+    )
+  '';
+
+  # Let’s wrap the programs not ending with bin
+  # until https://bugs.mysql.com/bug.php?id=91948 is fixed
+  postFixup = ''
+    find -L "$out/bin" -type f -executable -print0 \
+      | while IFS= read -r -d ''' file; do
+      if [[ "''${file}" != *-bin ]]; then
+        echo "Wrapping program $file"
+        wrapGApp "$file"
+      fi
+    done
+  '';
+
+  meta = {
+    description = "Visual MySQL database modeling, administration and querying tool";
+    longDescription = ''
+      MySQL Workbench is a modeling tool that allows you to design
+      and generate MySQL databases graphically. It also has administration
+      and query development modules where you can manage MySQL server instances
+      and execute SQL queries.
+    '';
+    homepage = "http://wb.mysql.com/";
+    license = lib.licenses.gpl2Only;
+    mainProgram = "mysql-workbench";
+    maintainers = with lib.maintainers; [ tomasajt ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f2036862232f..841f225681fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18148,7 +18148,7 @@ with pkgs;
 
   lice = python3Packages.callPackage ../tools/misc/lice { };
 
-  mysql-workbench = callPackage ../applications/misc/mysql-workbench (let mysql = mysql80; in {
+  mysql-workbench = callPackage ../by-name/my/mysql-workbench/package.nix (let mysql = mysql80; in {
     gdal = gdal.override {
       libmysqlclient = mysql;
     };
