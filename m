From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] smatch: move to by-name
Date: Sun, 22 Sep 2024 09:36:36 +0000
Message-ID: <343686.patch.75901da793b3@nixpkgs.nixlore.dev>
In-Reply-To: <343686@nixpkgs.nixlore.dev>
References: <343686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343686/commits/75901da793b398f87eeb62ddb92eb8bed461956c
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smatch/package.nix            | 50 +++++++++++++++++++
 .../tools/analysis/smatch/default.nix         | 50 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 50 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/sm/smatch/package.nix
 delete mode 100644 pkgs/development/tools/analysis/smatch/default.nix

diff --git a/pkgs/by-name/sm/smatch/package.nix b/pkgs/by-name/sm/smatch/package.nix
new file mode 100644
index 000000000000..6acf05652319
--- /dev/null
+++ b/pkgs/by-name/sm/smatch/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  sqlite,
+  openssl,
+  buildllvmsparse ? false,
+  buildc2xml ? false,
+  libllvm,
+  libxml2,
+}:
+let
+  version = "1.73";
+in
+stdenv.mkDerivation {
+  pname = "smatch";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "error27";
+    repo = "smatch";
+    rev = version;
+    sha256 = "sha256-Pv3bd2cjnQKnhH7TrkYWfDEeaq6u/q/iK1ZErzn6bME=";
+  };
+
+  NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isClang [
+    "-Wno-incompatible-function-pointer-types"
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    sqlite
+    openssl
+  ] ++ lib.optionals buildllvmsparse [ libllvm ] ++ lib.optionals buildc2xml [ libxml2.dev ];
+
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "CXX=${stdenv.cc.targetPrefix}c++"
+  ];
+
+  meta = {
+    description = "Semantic analysis tool for C";
+    homepage = "https://sparse.docs.kernel.org/";
+    maintainers = with lib.maintainers; [ momeemt ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/tools/analysis/smatch/default.nix b/pkgs/development/tools/analysis/smatch/default.nix
deleted file mode 100644
index 6acf05652319..000000000000
--- a/pkgs/development/tools/analysis/smatch/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  sqlite,
-  openssl,
-  buildllvmsparse ? false,
-  buildc2xml ? false,
-  libllvm,
-  libxml2,
-}:
-let
-  version = "1.73";
-in
-stdenv.mkDerivation {
-  pname = "smatch";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "error27";
-    repo = "smatch";
-    rev = version;
-    sha256 = "sha256-Pv3bd2cjnQKnhH7TrkYWfDEeaq6u/q/iK1ZErzn6bME=";
-  };
-
-  NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isClang [
-    "-Wno-incompatible-function-pointer-types"
-  ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    sqlite
-    openssl
-  ] ++ lib.optionals buildllvmsparse [ libllvm ] ++ lib.optionals buildc2xml [ libxml2.dev ];
-
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-    "CXX=${stdenv.cc.targetPrefix}c++"
-  ];
-
-  meta = {
-    description = "Semantic analysis tool for C";
-    homepage = "https://sparse.docs.kernel.org/";
-    maintainers = with lib.maintainers; [ momeemt ];
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 587c69d8ed05..2c8f4e00ee95 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18630,8 +18630,6 @@ with pkgs;
 
   sloc = nodePackages.sloc;
 
-  smatch = callPackage ../development/tools/analysis/smatch { };
-
   smc = callPackage ../tools/misc/smc { };
 
   snakemake = callPackage ../applications/science/misc/snakemake { };
