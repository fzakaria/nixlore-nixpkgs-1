From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] sfml_2: init at 2.6.2 (ex sfml)
Date: Fri, 07 Mar 2025 00:25:05 +0000
Message-ID: <387764.patch.03f0d12c6890@nixpkgs.nixlore.dev>
In-Reply-To: <387764@nixpkgs.nixlore.dev>
References: <387764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387764/commits/03f0d12c6890d25cceaeaaa45420f883fe7126ec
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sf/sfml/package.nix   | 77 ------------------------------
 pkgs/by-name/sf/sfml_2/package.nix | 77 ++++++++++++++++++++++++++++++
 2 files changed, 77 insertions(+), 77 deletions(-)
 delete mode 100644 pkgs/by-name/sf/sfml/package.nix
 create mode 100644 pkgs/by-name/sf/sfml_2/package.nix

diff --git a/pkgs/by-name/sf/sfml/package.nix b/pkgs/by-name/sf/sfml/package.nix
deleted file mode 100644
index 577952e20064..000000000000
--- a/pkgs/by-name/sf/sfml/package.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-
-  # nativeBuildInputs
-  cmake,
-
-  # buildInputs
-  flac,
-  freetype,
-  glew,
-  libjpeg,
-  libvorbis,
-  openal,
-  udev,
-  libX11,
-  libXcursor,
-  libXrandr,
-  libXrender,
-  xcbutilimage,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "sfml";
-  version = "2.6.2";
-
-  src = fetchFromGitHub {
-    owner = "SFML";
-    repo = "SFML";
-    tag = finalAttrs.version;
-    hash = "sha256-m8FVXM56qjuRKRmkcEcRI8v6IpaJxskoUQ+sNsR1EhM=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs =
-    [
-      flac
-      freetype
-      glew
-      libjpeg
-      libvorbis
-      openal
-    ]
-    ++ lib.optional stdenv.hostPlatform.isLinux udev
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-      libX11
-      libXcursor
-      libXrandr
-      libXrender
-      xcbutilimage
-    ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "SFML_INSTALL_PKGCONFIG_FILES" true)
-    (lib.cmakeFeature "SFML_MISC_INSTALL_PREFIX" "share/SFML")
-    (lib.cmakeBool "SFML_BUILD_FRAMEWORKS" false)
-    (lib.cmakeBool "SFML_USE_SYSTEM_DEPS" true)
-  ];
-
-  meta = {
-    description = "Simple and fast multimedia library";
-    homepage = "https://www.sfml-dev.org/";
-    changelog = "https://github.com/SFML/SFML/blob/${finalAttrs.version}/changelog.md";
-    longDescription = ''
-      SFML is a simple, fast, cross-platform and object-oriented multimedia API.
-      It provides access to windowing, graphics, audio and network.
-      It is written in C++, and has bindings for various languages such as C, .Net, Ruby, Python.
-    '';
-    license = lib.licenses.zlib;
-    maintainers = [ lib.maintainers.astsmtl ];
-    platforms = lib.platforms.unix;
-    badPlatforms = [
-      # error: implicit instantiation of undefined template 'std::char_traits<unsigned int>'
-      lib.systems.inspect.patterns.isDarwin
-    ];
-  };
-})
diff --git a/pkgs/by-name/sf/sfml_2/package.nix b/pkgs/by-name/sf/sfml_2/package.nix
new file mode 100644
index 000000000000..577952e20064
--- /dev/null
+++ b/pkgs/by-name/sf/sfml_2/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
+  cmake,
+
+  # buildInputs
+  flac,
+  freetype,
+  glew,
+  libjpeg,
+  libvorbis,
+  openal,
+  udev,
+  libX11,
+  libXcursor,
+  libXrandr,
+  libXrender,
+  xcbutilimage,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sfml";
+  version = "2.6.2";
+
+  src = fetchFromGitHub {
+    owner = "SFML";
+    repo = "SFML";
+    tag = finalAttrs.version;
+    hash = "sha256-m8FVXM56qjuRKRmkcEcRI8v6IpaJxskoUQ+sNsR1EhM=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs =
+    [
+      flac
+      freetype
+      glew
+      libjpeg
+      libvorbis
+      openal
+    ]
+    ++ lib.optional stdenv.hostPlatform.isLinux udev
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      libX11
+      libXcursor
+      libXrandr
+      libXrender
+      xcbutilimage
+    ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "SFML_INSTALL_PKGCONFIG_FILES" true)
+    (lib.cmakeFeature "SFML_MISC_INSTALL_PREFIX" "share/SFML")
+    (lib.cmakeBool "SFML_BUILD_FRAMEWORKS" false)
+    (lib.cmakeBool "SFML_USE_SYSTEM_DEPS" true)
+  ];
+
+  meta = {
+    description = "Simple and fast multimedia library";
+    homepage = "https://www.sfml-dev.org/";
+    changelog = "https://github.com/SFML/SFML/blob/${finalAttrs.version}/changelog.md";
+    longDescription = ''
+      SFML is a simple, fast, cross-platform and object-oriented multimedia API.
+      It provides access to windowing, graphics, audio and network.
+      It is written in C++, and has bindings for various languages such as C, .Net, Ruby, Python.
+    '';
+    license = lib.licenses.zlib;
+    maintainers = [ lib.maintainers.astsmtl ];
+    platforms = lib.platforms.unix;
+    badPlatforms = [
+      # error: implicit instantiation of undefined template 'std::char_traits<unsigned int>'
+      lib.systems.inspect.patterns.isDarwin
+    ];
+  };
+})
