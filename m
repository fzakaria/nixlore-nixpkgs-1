From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qastools: 0.23.0 -> 1.4.0
Date: Sun, 16 Mar 2025 14:12:48 +0000
Message-ID: <390394.patch.fb385d938452@nixpkgs.nixlore.dev>
In-Reply-To: <390394@nixpkgs.nixlore.dev>
References: <390394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390394/commits/fb385d93845243654fc5133a66f66de372ecd1fd
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Update to actual 1.4.0 version
* Modernize
* Switch to Qt6
* Move to pkgs/by-name
* Add myself as maintainer

Signed-off-by: Alexander V. Nikolaev <avn@avnik.info>
---
 pkgs/by-name/qa/qastools/package.nix  | 47 +++++++++++++++++++++++++++
 pkgs/tools/audio/qastools/default.nix | 40 -----------------------
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 47 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/qa/qastools/package.nix
 delete mode 100644 pkgs/tools/audio/qastools/default.nix

diff --git a/pkgs/by-name/qa/qastools/package.nix b/pkgs/by-name/qa/qastools/package.nix
new file mode 100644
index 000000000000..b94318db64e2
--- /dev/null
+++ b/pkgs/by-name/qa/qastools/package.nix
@@ -0,0 +1,47 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  cmake,
+  alsa-lib,
+  udev,
+  qt6Packages,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "qastools";
+  version = "1.4.0";
+
+  src = fetchFromGitLab {
+    owner = "sebholt";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-mJjhM1y50f44kvxMidM7uqlkkXx1sbJC21vIMEDenoU=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6Packages.wrapQtAppsHook
+  ];
+  buildInputs =
+    [
+      alsa-lib
+      udev
+    ]
+    ++ (with qt6Packages; [
+      qtbase
+      qtsvg
+      qttools
+    ]);
+
+  meta = with lib; {
+    description = "Collection of desktop applications for ALSA configuration";
+    homepage = "https://gitlab.com/sebholt/qastools";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      avnik
+      orivej
+    ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/tools/audio/qastools/default.nix b/pkgs/tools/audio/qastools/default.nix
deleted file mode 100644
index 37af3d9e7a61..000000000000
--- a/pkgs/tools/audio/qastools/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  fetchFromGitLab,
-  cmake,
-  alsa-lib,
-  udev,
-  qtbase,
-  qtsvg,
-  qttools,
-}:
-
-mkDerivation rec {
-  pname = "qastools";
-  version = "0.23.0";
-
-  src = fetchFromGitLab {
-    owner = "sebholt";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "19hn64hnvryfmrkdg6rqyzahdbqf1s5y3dcca389jj6sdx93b3ip";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [
-    alsa-lib
-    udev
-    qtbase
-    qtsvg
-    qttools
-  ];
-
-  meta = with lib; {
-    description = "Collection of desktop applications for ALSA configuration";
-    homepage = "https://gitlab.com/sebholt/qastools";
-    license = licenses.mit;
-    maintainers = with maintainers; [ orivej ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c13fd742be3..7a81833c89f0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4745,8 +4745,6 @@ with pkgs;
 
   quickbms = pkgsi686Linux.callPackage ../tools/archivers/quickbms { };
 
-  qastools = libsForQt5.callPackage ../tools/audio/qastools { };
-
   qdigidoc = libsForQt5.callPackage ../tools/security/qdigidoc { } ;
 
   qjournalctl = libsForQt5.callPackage ../applications/system/qjournalctl { };
