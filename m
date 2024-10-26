From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glaze: init at 4.0.0
Date: Sat, 26 Oct 2024 14:44:24 +0000
Message-ID: <351455.patch.9c67947df361@nixpkgs.nixlore.dev>
In-Reply-To: <351455@nixpkgs.nixlore.dev>
References: <351455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351455/commits/9c67947df36110cd5247bbc4adf542250f53e4a1
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/stephenberry/glaze/releases/tag/v4.0.0
---
 ...not-fetch-external-resources-via-Git.patch | 33 ++++++++++
 pkgs/by-name/gl/glaze/package.nix             | 60 +++++++++++++++++++
 2 files changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/gl/glaze/0001-Do-not-fetch-external-resources-via-Git.patch
 create mode 100644 pkgs/by-name/gl/glaze/package.nix

diff --git a/pkgs/by-name/gl/glaze/0001-Do-not-fetch-external-resources-via-Git.patch b/pkgs/by-name/gl/glaze/0001-Do-not-fetch-external-resources-via-Git.patch
new file mode 100644
index 000000000000..a3a376d134ea
--- /dev/null
+++ b/pkgs/by-name/gl/glaze/0001-Do-not-fetch-external-resources-via-Git.patch
@@ -0,0 +1,33 @@
+diff --git a/tests/CMakeLists.txt b/tests/CMakeLists.txt
+index a3bb3998..8c90058d 100644
+--- a/tests/CMakeLists.txt
++++ b/tests/CMakeLists.txt
+@@ -5,9 +5,7 @@ set(BOOST_UT_DISABLE_MODULE ON CACHE INTERNAL "")
+ 
+ FetchContent_Declare(
+   ut
+-  GIT_REPOSITORY https://github.com/openalgz/ut
+-  GIT_TAG v0.0.3
+-  GIT_SHALLOW TRUE
++  SOURCE_DIR @UT_DIR@
+ )
+ 
+ message(STATUS "Fetching dependencies...")
+diff --git a/tests/asio_repe/CMakeLists.txt b/tests/asio_repe/CMakeLists.txt
+index 70417b38..265e49c9 100644
+--- a/tests/asio_repe/CMakeLists.txt
++++ b/tests/asio_repe/CMakeLists.txt
+@@ -2,9 +2,7 @@ project(asio_repe)
+ 
+ FetchContent_Declare(
+     asio
+-    GIT_REPOSITORY https://github.com/chriskohlhoff/asio.git
+-    GIT_TAG asio-1-30-1
+-    GIT_SHALLOW TRUE
++    SOURCE_DIR @ASIO_DIR@
+ )
+ FetchContent_GetProperties(asio)
+ if(NOT asio_POPULATED)
+-- 
+2.44.1
+
diff --git a/pkgs/by-name/gl/glaze/package.nix b/pkgs/by-name/gl/glaze/package.nix
new file mode 100644
index 000000000000..946ef078fdab
--- /dev/null
+++ b/pkgs/by-name/gl/glaze/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  cmake,
+  eigen,
+  asio,
+  boost,
+}:
+
+let
+  # Very recent library, probably specific to glaze, by the same author
+  #
+  # Description: "A stripped down fork of boost-ext ut2"
+  # Homepage: "https://github.com/openalgz/ut"
+  ut_src = fetchFromGitHub {
+    owner = "openalgz";
+    repo = "ut";
+    rev = "v0.0.3";
+    hash = "sha256-lhq8Wy/Y7yehs5KgMAvLvsu09YCO6LPabfkjSDH56/Y=";
+  };
+in
+
+stdenv.mkDerivation rec {
+  pname = "glaze";
+  version = "4.0.0";
+
+  src = fetchFromGitHub {
+    owner = "stephenberry";
+    repo = "glaze";
+    rev = "v${version}";
+    hash = "sha256-zaGKYEnYTyAhtP0Hywxp8Y33wvjB1RkEoOGF41CaVnY=";
+  };
+
+  patches = [ ./0001-Do-not-fetch-external-resources-via-Git.patch ];
+
+  postPatch = ''
+    substituteInPlace tests/CMakeLists.txt --subst-var-by UT_DIR ${ut_src}
+
+    mkdir -p $TMPDIR/asio
+    tar xf ${asio.src} -C $TMPDIR/asio --strip-components 1
+    substituteInPlace tests/asio_repe/CMakeLists.txt --subst-var-by ASIO_DIR $TMPDIR/asio
+  '';
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ boost ];
+
+  doCheck = true;
+
+  checkInputs = [ eigen ];
+
+  meta = with lib; {
+    description = "Extremely fast, in memory, JSON and interface library for modern C++";
+    homepage = "https://github.com/stephenberry/glaze";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ panicgh ];
+  };
+}
