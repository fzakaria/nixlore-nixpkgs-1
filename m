From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nmapsi4: move to by-name
Date: Sun, 21 Jul 2024 18:38:04 +0000
Message-ID: <328957.patch.a3140b5bc8d0@nixpkgs.nixlore.dev>
In-Reply-To: <328957@nixpkgs.nixlore.dev>
References: <328957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328957/commits/a3140b5bc8d08da6f759a88aef1826b9f2aa5465
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmapsi4/package.nix | 58 +++++++++++++++++++++++++++
 pkgs/tools/security/nmap/qt.nix     | 61 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 -
 3 files changed, 58 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/nm/nmapsi4/package.nix
 delete mode 100644 pkgs/tools/security/nmap/qt.nix

diff --git a/pkgs/by-name/nm/nmapsi4/package.nix b/pkgs/by-name/nm/nmapsi4/package.nix
new file mode 100644
index 000000000000..9faf7eb46e02
--- /dev/null
+++ b/pkgs/by-name/nm/nmapsi4/package.nix
@@ -0,0 +1,58 @@
+{ lib, stdenv
+, fetchFromGitHub
+, cmake
+, pkg-config
+, dnsutils
+, nmap
+, libsForQt5
+}:
+
+stdenv.mkDerivation rec {
+  pname = "nmapsi4";
+  version = "0.5-alpha2";
+
+  src = fetchFromGitHub {
+    owner = "nmapsi4";
+    repo = "nmapsi4";
+    rev = "v${version}";
+    sha256 = "sha256-q3XfwJ4TGK4E58haN0Q0xRH4GDpKD8VZzyxHe/VwBqY=";
+  };
+
+  nativeBuildInputs = [ cmake pkg-config libsForQt5.wrapQtAppsHook ];
+
+  buildInputs = with libsForQt5; [ qtbase qtscript qtwebengine ];
+
+  postPatch = ''
+    substituteInPlace src/platform/digmanager.cpp \
+      --replace '"dig"' '"${dnsutils}/bin/dig"'
+    substituteInPlace src/platform/discover.cpp \
+        --replace '"nping"' '"${nmap}/bin/nping"'
+    for f in \
+      src/platform/monitor/monitor.cpp \
+      src/platform/nsemanager.cpp ; do
+
+      substituteInPlace $f \
+        --replace '"nmap"'  '"${nmap}/bin/nmap"'
+    done
+  '';
+
+  postInstall = ''
+    mv $out/share/applications/kde4/*.desktop $out/share/applications
+    rmdir $out/share/applications/kde4
+
+    for f in $out/share/applications/* ; do
+      substituteInPlace $f \
+        --replace Qt4                   Qt5 \
+        --replace Exec=nmapsi4          Exec=$out/bin/nmapsi4 \
+        --replace "Exec=kdesu nmapsi4" "Exec=kdesu $out/bin/nmapsi4"
+    done
+  '';
+
+  meta = with lib; {
+    description = "Qt frontend for nmap";
+    mainProgram = "nmapsi4";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ peterhoeg ];
+    inherit (src.meta) homepage;
+  };
+}
diff --git a/pkgs/tools/security/nmap/qt.nix b/pkgs/tools/security/nmap/qt.nix
deleted file mode 100644
index 956649088ff3..000000000000
--- a/pkgs/tools/security/nmap/qt.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{ lib, stdenv
-, fetchFromGitHub
-, cmake
-, pkg-config
-, wrapQtAppsHook
-, dnsutils
-, nmap
-, qtbase
-, qtscript
-, qtwebengine
-}:
-
-stdenv.mkDerivation rec {
-  pname = "nmapsi4";
-  version = "0.5-alpha2";
-
-  src = fetchFromGitHub {
-    owner = "nmapsi4";
-    repo = "nmapsi4";
-    rev = "v${version}";
-    sha256 = "sha256-q3XfwJ4TGK4E58haN0Q0xRH4GDpKD8VZzyxHe/VwBqY=";
-  };
-
-  nativeBuildInputs = [ cmake pkg-config wrapQtAppsHook ];
-
-  buildInputs = [ qtbase qtscript qtwebengine ];
-
-  postPatch = ''
-    substituteInPlace src/platform/digmanager.cpp \
-      --replace '"dig"' '"${dnsutils}/bin/dig"'
-    substituteInPlace src/platform/discover.cpp \
-        --replace '"nping"' '"${nmap}/bin/nping"'
-    for f in \
-      src/platform/monitor/monitor.cpp \
-      src/platform/nsemanager.cpp ; do
-
-      substituteInPlace $f \
-        --replace '"nmap"'  '"${nmap}/bin/nmap"'
-    done
-  '';
-
-  postInstall = ''
-    mv $out/share/applications/kde4/*.desktop $out/share/applications
-    rmdir $out/share/applications/kde4
-
-    for f in $out/share/applications/* ; do
-      substituteInPlace $f \
-        --replace Qt4                   Qt5 \
-        --replace Exec=nmapsi4          Exec=$out/bin/nmapsi4 \
-        --replace "Exec=kdesu nmapsi4" "Exec=kdesu $out/bin/nmapsi4"
-    done
-  '';
-
-  meta = with lib; {
-    description = "Qt frontend for nmap";
-    mainProgram = "nmapsi4";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ peterhoeg ];
-    inherit (src.meta) homepage;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 54f6c87c243f..b1bd1f2b7422 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10927,8 +10927,6 @@ with pkgs;
 
   nmap-formatter = callPackage ../tools/security/nmap-formatter { };
 
-  nmapsi4 = libsForQt5.callPackage ../tools/security/nmap/qt.nix { };
-
   noise-repellent = callPackage ../applications/audio/noise-repellent { };
 
   noisetorch = callPackage ../applications/audio/noisetorch { };
