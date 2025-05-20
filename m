From: "Icy-Thought" <icy-thought@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mupdf: 1.25.3 -> 1.26.1
Date: Tue, 20 May 2025 13:27:27 +0000
Message-ID: <409069.patch.5210b0d200b9@nixpkgs.nixlore.dev>
In-Reply-To: <409069@nixpkgs.nixlore.dev>
References: <409069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409069/commits/5210b0d200b9f93668eb494a16d54340aff2651f
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mu/mupdf/fix-darwin-system-deps.patch     | 43 +++----------------
 pkgs/by-name/mu/mupdf/package.nix             |  6 +--
 2 files changed, 8 insertions(+), 41 deletions(-)

diff --git a/pkgs/by-name/mu/mupdf/fix-darwin-system-deps.patch b/pkgs/by-name/mu/mupdf/fix-darwin-system-deps.patch
index 4a170b4c1d06..992d9a47bfd3 100644
--- a/pkgs/by-name/mu/mupdf/fix-darwin-system-deps.patch
+++ b/pkgs/by-name/mu/mupdf/fix-darwin-system-deps.patch
@@ -2,26 +2,7 @@ diff --git a/Makerules b/Makerules
 index f582dc061..2da5680b6 100644
 --- a/Makerules
 +++ b/Makerules
-@@ -178,39 +178,20 @@ ifneq "$(CLUSTER)" ""
- endif
- 
- ifeq ($(OS),Linux)
--    LINUX_OR_OPENBSD := yes
-+    LINUX_OR_OPENBSD_OR_MACOS := yes
- endif
- ifeq ($(OS),OpenBSD)
--    LINUX_OR_OPENBSD := yes
-+    LINUX_OR_OPENBSD_OR_MACOS := yes
-+endif
-+ifeq ($(OS),MACOS)
-+    LINUX_OR_OPENBSD_OR_MACOS := yes
- endif
- 
- ifeq ($(OS),MINGW)
-   WINDRES := windres
-   HAVE_WIN32 := yes
- 
--else ifeq ($(OS),MACOS)
+@@ -193,20 +193,0 @@ ifeq ($(OS),Darwin)
 -  HAVE_GLUT := yes
 -  SYS_GLUT_CFLAGS := -Wno-deprecated-declarations
 -  SYS_GLUT_LIBS := -framework GLUT -framework OpenGL
@@ -38,23 +19,9 @@ index f582dc061..2da5680b6 100644
 -  else
 -    HAVE_LIBCRYPTO := $(shell pkg-config --exists 'libcrypto >= 1.1.0' && echo yes)
 -    ifeq ($(HAVE_LIBCRYPTO),yes)
--	  LIBCRYPTO_CFLAGS := $(shell pkg-config --cflags libcrypto) -DHAVE_LIBCRYPTO
--	  LIBCRYPTO_LIBS := $(shell pkg-config --libs libcrypto)
+-      LIBCRYPTO_CFLAGS := $(shell pkg-config --cflags libcrypto) -DHAVE_LIBCRYPTO
+-      LIBCRYPTO_LIBS := $(shell pkg-config --libs libcrypto)
 -    endif
 -  endif
--
--else ifeq ($(LINUX_OR_OPENBSD),yes)
-+else ifeq ($(LINUX_OR_OPENBSD_OR_MACOS),yes)
- 
-   ifeq ($(OS),Linux)
-     HAVE_OBJCOPY := yes
-@@ -274,6 +255,9 @@ else ifeq ($(LINUX_OR_OPENBSD),yes)
-     ifeq ($(OS),OpenBSD)
-       SYS_GLUT_CFLAGS := $(shell pkg-config --cflags glut gl)
-       SYS_GLUT_LIBS := $(shell pkg-config --libs glut gl)
-+    else ifeq ($(OS),MACOS)
-+      SYS_GLUT_CFLAGS := -Wno-deprecated-declarations
-+      SYS_GLUT_LIBS := -framework GLUT -framework OpenGL
-     else
-       SYS_GLUT_CFLAGS :=
-       SYS_GLUT_LIBS := -lglut -lGL
+
+else
diff --git a/pkgs/by-name/mu/mupdf/package.nix b/pkgs/by-name/mu/mupdf/package.nix
index 50344eb22589..b17cac3b0442 100644
--- a/pkgs/by-name/mu/mupdf/package.nix
+++ b/pkgs/by-name/mu/mupdf/package.nix
@@ -61,12 +61,12 @@ let
 in
 
 stdenv.mkDerivation rec {
-  version = "1.25.3";
+  version = "1.26.1";
   pname = "mupdf";
 
   src = fetchurl {
     url = "https://mupdf.com/downloads/archive/${pname}-${version}-source.tar.gz";
-    hash = "sha256-uXTXBqloBTPRBLQRIiTHvz3pPye+fKQbS/tRVSYk8Kk=";
+    hash = "sha256-vc4BfHdnRMKIsCECl37gN4y0NseN+BJ6I/KB8TYEBv0=";
   };
 
   patches = [
@@ -257,7 +257,7 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  env.USE_SONAME = "no";
+  env.USE_SONAME = "yes";
 
   passthru = {
     tests = {
