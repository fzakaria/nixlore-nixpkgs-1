From: "Matt Traudt" <sirmatt@ksu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] grab-site: move to by-name hier
Date: Fri, 21 Jun 2024 21:32:57 +0000
Message-ID: <321601.patch.f1d601d3d426@nixpkgs.nixlore.dev>
In-Reply-To: <321601@nixpkgs.nixlore.dev>
References: <321601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321601/commits/f1d601d3d426458c2d0efe62a14631dfc4e9a18e
X-GitHub-Login: pastly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grab-site/package.nix   | 46 +++++++++++++++++++++++++
 pkgs/tools/backup/grab-site/default.nix | 46 -------------------------
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 46 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/gr/grab-site/package.nix
 delete mode 100644 pkgs/tools/backup/grab-site/default.nix

diff --git a/pkgs/by-name/gr/grab-site/package.nix b/pkgs/by-name/gr/grab-site/package.nix
new file mode 100644
index 000000000000..273f7e22a381
--- /dev/null
+++ b/pkgs/by-name/gr/grab-site/package.nix
@@ -0,0 +1,46 @@
+{ lib
+, python312
+, fetchPypi
+, fetchFromGitHub
+}:
+with python312.pkgs;
+buildPythonApplication rec {
+  pname = "grab-site";
+  version = "2.2.7";
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    rev = version;
+    owner = "ArchiveTeam";
+    repo = "grab-site";
+    hash = "sha256-tf8GyFjya3+TVc2VjlY6ztfjCJgof6tg4an18pz+Ig8=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail '"wpull @ https://github.com/ArchiveTeam/ludios_wpull/tarball/master#egg=wpull-3.0.9"' '"wpull"'
+  '';
+
+  propagatedBuildInputs = [
+    click
+    ludios_wpull
+    manhole
+    lmdb
+    autobahn
+    fb-re2
+    websockets
+    faust-cchardet
+  ];
+
+  checkPhase = ''
+    export PATH=$PATH:$out/bin
+    bash ./tests/offline-tests
+  '';
+
+  meta = with lib; {
+    description = "Crawler for web archiving with WARC output";
+    homepage = "https://github.com/ArchiveTeam/grab-site";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/tools/backup/grab-site/default.nix b/pkgs/tools/backup/grab-site/default.nix
deleted file mode 100644
index 273f7e22a381..000000000000
--- a/pkgs/tools/backup/grab-site/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ lib
-, python312
-, fetchPypi
-, fetchFromGitHub
-}:
-with python312.pkgs;
-buildPythonApplication rec {
-  pname = "grab-site";
-  version = "2.2.7";
-
-  disabled = pythonOlder "3.12";
-
-  src = fetchFromGitHub {
-    rev = version;
-    owner = "ArchiveTeam";
-    repo = "grab-site";
-    hash = "sha256-tf8GyFjya3+TVc2VjlY6ztfjCJgof6tg4an18pz+Ig8=";
-  };
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail '"wpull @ https://github.com/ArchiveTeam/ludios_wpull/tarball/master#egg=wpull-3.0.9"' '"wpull"'
-  '';
-
-  propagatedBuildInputs = [
-    click
-    ludios_wpull
-    manhole
-    lmdb
-    autobahn
-    fb-re2
-    websockets
-    faust-cchardet
-  ];
-
-  checkPhase = ''
-    export PATH=$PATH:$out/bin
-    bash ./tests/offline-tests
-  '';
-
-  meta = with lib; {
-    description = "Crawler for web archiving with WARC output";
-    homepage = "https://github.com/ArchiveTeam/grab-site";
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4cb7b78fb33a..a5020c42dfb9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20981,8 +20981,6 @@ with pkgs;
 
   gperftools = callPackage ../development/libraries/gperftools { };
 
-  grab-site = callPackage ../tools/backup/grab-site { };
-
   grilo = callPackage ../development/libraries/grilo { };
 
   grilo-plugins = callPackage ../development/libraries/grilo-plugins { };
