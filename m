From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] guile-sqlite3: migrate to by-name
Date: Mon, 19 Aug 2024 16:48:27 +0000
Message-ID: <335856.patch.7e1ddd1a4a36@nixpkgs.nixlore.dev>
In-Reply-To: <335856@nixpkgs.nixlore.dev>
References: <335856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335856/commits/7e1ddd1a4a3668a51845741cd368e22c1bc91cc5
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-sqlite3/package.nix     | 46 +++++++++++++++++++
 .../guile-modules/guile-sqlite3/default.nix   | 46 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 46 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/gu/guile-sqlite3/package.nix
 delete mode 100644 pkgs/development/guile-modules/guile-sqlite3/default.nix

diff --git a/pkgs/by-name/gu/guile-sqlite3/package.nix b/pkgs/by-name/gu/guile-sqlite3/package.nix
new file mode 100644
index 000000000000..4b309f7fbe5d
--- /dev/null
+++ b/pkgs/by-name/gu/guile-sqlite3/package.nix
@@ -0,0 +1,46 @@
+{ lib
+, stdenv
+, fetchFromGitea
+, guile
+, autoreconfHook
+, pkg-config
+, texinfo
+, sqlite
+}:
+
+stdenv.mkDerivation rec {
+  pname = "guile-sqlite3";
+  version = "0.1.3";
+
+  src = fetchFromGitea {
+    domain = "notabug.org";
+    owner = pname;
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-C1a6lMK4O49043coh8EQkTWALrPolitig3eYf+l+HmM=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    autoreconfHook
+    guile
+    pkg-config
+    texinfo
+  ];
+  buildInputs = [
+    guile
+    sqlite
+  ];
+
+  doCheck = true;
+  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Guile bindings for the SQLite3 database engine";
+    homepage = "https://notabug.org/guile-sqlite3/guile-sqlite3";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ miangraham ];
+    platforms = guile.meta.platforms;
+  };
+}
diff --git a/pkgs/development/guile-modules/guile-sqlite3/default.nix b/pkgs/development/guile-modules/guile-sqlite3/default.nix
deleted file mode 100644
index 4b309f7fbe5d..000000000000
--- a/pkgs/development/guile-modules/guile-sqlite3/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitea
-, guile
-, autoreconfHook
-, pkg-config
-, texinfo
-, sqlite
-}:
-
-stdenv.mkDerivation rec {
-  pname = "guile-sqlite3";
-  version = "0.1.3";
-
-  src = fetchFromGitea {
-    domain = "notabug.org";
-    owner = pname;
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-C1a6lMK4O49043coh8EQkTWALrPolitig3eYf+l+HmM=";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    autoreconfHook
-    guile
-    pkg-config
-    texinfo
-  ];
-  buildInputs = [
-    guile
-    sqlite
-  ];
-
-  doCheck = true;
-  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "Guile bindings for the SQLite3 database engine";
-    homepage = "https://notabug.org/guile-sqlite3/guile-sqlite3";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ miangraham ];
-    platforms = guile.meta.platforms;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9775674b0f0f..ae6579c500f6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17203,8 +17203,6 @@ with pkgs;
 
   guile-sdl2 = callPackage ../development/guile-modules/guile-sdl2 { };
 
-  guile-sqlite3 = callPackage ../development/guile-modules/guile-sqlite3 { };
-
   guile-ssh = callPackage ../development/guile-modules/guile-ssh { };
 
   guile-xcb = callPackage ../development/guile-modules/guile-xcb {
