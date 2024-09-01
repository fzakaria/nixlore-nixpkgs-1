From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] tomlplusplus: move to by-name
Date: Sun, 01 Sep 2024 14:52:13 +0000
Message-ID: <338825.patch.4af69f9c3a03@nixpkgs.nixlore.dev>
In-Reply-To: <338825@nixpkgs.nixlore.dev>
References: <338825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338825/commits/4af69f9c3a037ea8816ca28a9c3085578ce855d1
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/to/tomlplusplus/package.nix      | 67 +++++++++++++++++++
 .../libraries/tomlplusplus/default.nix        | 67 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 67 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/by-name/to/tomlplusplus/package.nix
 delete mode 100644 pkgs/development/libraries/tomlplusplus/default.nix

diff --git a/pkgs/by-name/to/tomlplusplus/package.nix b/pkgs/by-name/to/tomlplusplus/package.nix
new file mode 100644
index 000000000000..38217f3f2b57
--- /dev/null
+++ b/pkgs/by-name/to/tomlplusplus/package.nix
@@ -0,0 +1,67 @@
+{
+  cmake,
+  fetchFromGitHub,
+  fetchpatch2,
+  glibcLocales,
+  lib,
+  meson,
+  ninja,
+  nix-update-script,
+  pkg-config,
+  stdenv,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tomlplusplus";
+  version = "3.4.0";
+
+  src = fetchFromGitHub {
+    owner = "marzer";
+    repo = "tomlplusplus";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-h5tbO0Rv2tZezY58yUbyRVpsfRjY3i+5TPkkxr6La8M=";
+  };
+
+  patches = [
+    # https://github.com/marzer/tomlplusplus/pull/233
+    (fetchpatch2 {
+      name = "tomlplusplus-install-example-programs.patch";
+      url = "https://github.com/marzer/tomlplusplus/commit/8128eb632325d1820f4d17dd8250dcda6ab07743.patch";
+      hash = "sha256-7m2P+e1/OASHrzm9LSy6RnayS/kGxFC82xOyGBGXeG0=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    meson
+    cmake
+    ninja
+    pkg-config
+  ];
+
+  checkInputs = [
+    glibcLocales
+  ];
+
+  doCheck = true;
+  mesonFlags = [
+    "-Dbuild_tests=${lib.boolToString finalAttrs.doCheck}"
+    "-Dbuild_examples=true"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+    };
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/marzer/tomlplusplus";
+    description = "Header-only TOML config file parser and serializer for C++17";
+    license = licenses.mit;
+    maintainers = with maintainers; [ Scrumplex ];
+    pkgConfigModules = [ "tomlplusplus" ];
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/development/libraries/tomlplusplus/default.nix b/pkgs/development/libraries/tomlplusplus/default.nix
deleted file mode 100644
index 38217f3f2b57..000000000000
--- a/pkgs/development/libraries/tomlplusplus/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  cmake,
-  fetchFromGitHub,
-  fetchpatch2,
-  glibcLocales,
-  lib,
-  meson,
-  ninja,
-  nix-update-script,
-  pkg-config,
-  stdenv,
-  testers,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "tomlplusplus";
-  version = "3.4.0";
-
-  src = fetchFromGitHub {
-    owner = "marzer";
-    repo = "tomlplusplus";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-h5tbO0Rv2tZezY58yUbyRVpsfRjY3i+5TPkkxr6La8M=";
-  };
-
-  patches = [
-    # https://github.com/marzer/tomlplusplus/pull/233
-    (fetchpatch2 {
-      name = "tomlplusplus-install-example-programs.patch";
-      url = "https://github.com/marzer/tomlplusplus/commit/8128eb632325d1820f4d17dd8250dcda6ab07743.patch";
-      hash = "sha256-7m2P+e1/OASHrzm9LSy6RnayS/kGxFC82xOyGBGXeG0=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    meson
-    cmake
-    ninja
-    pkg-config
-  ];
-
-  checkInputs = [
-    glibcLocales
-  ];
-
-  doCheck = true;
-  mesonFlags = [
-    "-Dbuild_tests=${lib.boolToString finalAttrs.doCheck}"
-    "-Dbuild_examples=true"
-  ];
-
-  passthru = {
-    updateScript = nix-update-script { };
-    tests.pkg-config = testers.hasPkgConfigModules {
-      package = finalAttrs.finalPackage;
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://github.com/marzer/tomlplusplus";
-    description = "Header-only TOML config file parser and serializer for C++17";
-    license = licenses.mit;
-    maintainers = with maintainers; [ Scrumplex ];
-    pkgConfigModules = [ "tomlplusplus" ];
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ab4e0b8b7236..bc70a9633e3e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23293,8 +23293,6 @@ with pkgs;
 
   kyotocabinet = callPackage ../development/libraries/kyotocabinet { };
 
-  tomlplusplus = callPackage ../development/libraries/tomlplusplus { };
-
   tokyocabinet = callPackage ../development/libraries/tokyo-cabinet { };
 
   tokyotyrant = callPackage ../development/libraries/tokyo-tyrant { };
