From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] redo: moved to by-name
Date: Wed, 25 Sep 2024 15:06:58 +0000
Message-ID: <344454.patch.31ec73e49bb0@nixpkgs.nixlore.dev>
In-Reply-To: <344454@nixpkgs.nixlore.dev>
References: <344454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344454/commits/31ec73e49bb0b9100da163246f497d9cd2409429
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redo/package.nix              | 39 +++++++++++++++++++
 .../tools/build-managers/redo/default.nix     | 39 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 39 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/re/redo/package.nix
 delete mode 100644 pkgs/development/tools/build-managers/redo/default.nix

diff --git a/pkgs/by-name/re/redo/package.nix b/pkgs/by-name/re/redo/package.nix
new file mode 100644
index 000000000000..8e3e138501e9
--- /dev/null
+++ b/pkgs/by-name/re/redo/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  perl,
+}:
+
+stdenv.mkDerivation {
+  pname = "redo";
+  version = "1.4";
+
+  src = fetchFromGitHub {
+    owner = "jdebp";
+    repo = "redo";
+    rev = "91f5462339ef6373f9ac80902cfae2b614e2902b";
+    hash = "sha256-cA8UN4aQnJ8VyMW3mDOIPna4Ucw1kp8CirZTDhSoCpU=";
+  };
+
+  nativeBuildInputs = [
+    perl # for pod2man
+  ];
+
+  buildPhase = ''
+    package/compile
+  '';
+
+  installPhase = ''
+    package/export $out/
+  '';
+
+  meta = {
+    homepage = "https://github.com/jdebp/redo";
+    description = "System for building target files from source files";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ momeemt ];
+    mainProgram = "redo";
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/tools/build-managers/redo/default.nix b/pkgs/development/tools/build-managers/redo/default.nix
deleted file mode 100644
index 8e3e138501e9..000000000000
--- a/pkgs/development/tools/build-managers/redo/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  perl,
-}:
-
-stdenv.mkDerivation {
-  pname = "redo";
-  version = "1.4";
-
-  src = fetchFromGitHub {
-    owner = "jdebp";
-    repo = "redo";
-    rev = "91f5462339ef6373f9ac80902cfae2b614e2902b";
-    hash = "sha256-cA8UN4aQnJ8VyMW3mDOIPna4Ucw1kp8CirZTDhSoCpU=";
-  };
-
-  nativeBuildInputs = [
-    perl # for pod2man
-  ];
-
-  buildPhase = ''
-    package/compile
-  '';
-
-  installPhase = ''
-    package/export $out/
-  '';
-
-  meta = {
-    homepage = "https://github.com/jdebp/redo";
-    description = "System for building target files from source files";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ momeemt ];
-    mainProgram = "redo";
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20802383bd4c..cd0763101b37 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18460,8 +18460,6 @@ with pkgs;
 
   redisinsight = callPackage ../development/tools/redisinsight { };
 
-  redo = callPackage ../development/tools/build-managers/redo { };
-
   redo-apenwarr = callPackage ../development/tools/build-managers/redo-apenwarr { };
 
   redo-c = callPackage ../development/tools/build-managers/redo-c { };
