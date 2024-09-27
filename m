From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] luckybackup: migrate to by-name
Date: Fri, 27 Sep 2024 19:59:27 +0000
Message-ID: <344939.patch.758ee91317ea@nixpkgs.nixlore.dev>
In-Reply-To: <344939@nixpkgs.nixlore.dev>
References: <344939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344939/commits/758ee91317eafeaa1f3bbaf976af04e0efbe866c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luckybackup/package.nix   | 44 +++++++++++++++++++++++
 pkgs/tools/backup/luckybackup/default.nix | 44 -----------------------
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 44 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/lu/luckybackup/package.nix
 delete mode 100644 pkgs/tools/backup/luckybackup/default.nix

diff --git a/pkgs/by-name/lu/luckybackup/package.nix b/pkgs/by-name/lu/luckybackup/package.nix
new file mode 100644
index 000000000000..8f51f494b742
--- /dev/null
+++ b/pkgs/by-name/lu/luckybackup/package.nix
@@ -0,0 +1,44 @@
+{ stdenv, lib, fetchurl
+, pkg-config, libtool, qt5
+, rsync, openssh
+}:
+
+stdenv.mkDerivation rec {
+  pname = "luckybackup";
+  version = "0.5.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/project/luckybackup/${version}/source/${pname}-${version}.tar.gz";
+    sha256 = "0nwjsk1j33pm8882jbj8h6nxn6n5ab9dxqpqkay65pfbhcjay0g8";
+  };
+
+  buildInputs = [ rsync openssh ];
+
+  nativeBuildInputs = [ pkg-config libtool qt5.qmake qt5.wrapQtAppsHook ];
+
+  prePatch = ''
+    for File in luckybackup.pro menu/luckybackup-pkexec \
+        menu/luckybackup-su.desktop menu/luckybackup.desktop \
+        menu/net.luckybackup.su.policy src/functions.cpp \
+        src/global.cpp src/scheduleDialog.cpp; do
+      substituteInPlace $File --replace "/usr" "$out"
+    done
+  '';
+
+  meta = with lib; {
+    description = "Powerful, fast and reliable backup & sync tool";
+    longDescription = ''
+      luckyBackup is an application for data back-up and synchronization
+      powered by the rsync tool.
+
+      It is simple to use, fast (transfers over only changes made and not
+      all data), safe (keeps your data safe by checking all declared directories
+      before proceeding in any data manipulation), reliable and fully
+      customizable.
+    '';
+    homepage = "https://luckybackup.sourceforge.net/";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ AndersonTorres ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/tools/backup/luckybackup/default.nix b/pkgs/tools/backup/luckybackup/default.nix
deleted file mode 100644
index 8f51f494b742..000000000000
--- a/pkgs/tools/backup/luckybackup/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ stdenv, lib, fetchurl
-, pkg-config, libtool, qt5
-, rsync, openssh
-}:
-
-stdenv.mkDerivation rec {
-  pname = "luckybackup";
-  version = "0.5.0";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/project/luckybackup/${version}/source/${pname}-${version}.tar.gz";
-    sha256 = "0nwjsk1j33pm8882jbj8h6nxn6n5ab9dxqpqkay65pfbhcjay0g8";
-  };
-
-  buildInputs = [ rsync openssh ];
-
-  nativeBuildInputs = [ pkg-config libtool qt5.qmake qt5.wrapQtAppsHook ];
-
-  prePatch = ''
-    for File in luckybackup.pro menu/luckybackup-pkexec \
-        menu/luckybackup-su.desktop menu/luckybackup.desktop \
-        menu/net.luckybackup.su.policy src/functions.cpp \
-        src/global.cpp src/scheduleDialog.cpp; do
-      substituteInPlace $File --replace "/usr" "$out"
-    done
-  '';
-
-  meta = with lib; {
-    description = "Powerful, fast and reliable backup & sync tool";
-    longDescription = ''
-      luckyBackup is an application for data back-up and synchronization
-      powered by the rsync tool.
-
-      It is simple to use, fast (transfers over only changes made and not
-      all data), safe (keeps your data safe by checking all declared directories
-      before proceeding in any data manipulation), reliable and fully
-      customizable.
-    '';
-    homepage = "https://luckybackup.sourceforge.net/";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2d0f76293fa..d63847c14ac1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7203,8 +7203,6 @@ with pkgs;
 
   evtx = callPackage ../tools/security/evtx { };
 
-  luckybackup = callPackage ../tools/backup/luckybackup { };
-
   kics = callPackage ../tools/admin/kics { };
 
   kramdown-asciidoc = callPackage ../tools/typesetting/kramdown-asciidoc { };
