From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bossa: move to pkgs/by-name
Date: Tue, 31 Dec 2024 20:58:58 +0000
Message-ID: <369779.patch.6b5473f7a207@nixpkgs.nixlore.dev>
In-Reply-To: <369779@nixpkgs.nixlore.dev>
References: <369779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369779/commits/6b5473f7a2073f8e522dbbc5caeeda222a23c710
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bossa-arduino/package.nix   |  13 +++
 pkgs/by-name/bo/bossa/bin2c.c               | 122 ++++++++++++++++++++
 pkgs/by-name/bo/bossa/package.nix           |  88 ++++++++++++++
 pkgs/development/embedded/bossa/arduino.nix |  13 ---
 pkgs/development/embedded/bossa/bin2c.c     | 122 --------------------
 pkgs/development/embedded/bossa/default.nix |  88 --------------
 pkgs/top-level/all-packages.nix             |   4 -
 7 files changed, 223 insertions(+), 227 deletions(-)
 create mode 100644 pkgs/by-name/bo/bossa-arduino/package.nix
 create mode 100644 pkgs/by-name/bo/bossa/bin2c.c
 create mode 100644 pkgs/by-name/bo/bossa/package.nix
 delete mode 100644 pkgs/development/embedded/bossa/arduino.nix
 delete mode 100644 pkgs/development/embedded/bossa/bin2c.c
 delete mode 100644 pkgs/development/embedded/bossa/default.nix

diff --git a/pkgs/by-name/bo/bossa-arduino/package.nix b/pkgs/by-name/bo/bossa-arduino/package.nix
new file mode 100644
index 000000000000..519b9820278b
--- /dev/null
+++ b/pkgs/by-name/bo/bossa-arduino/package.nix
@@ -0,0 +1,13 @@
+{ bossa, fetchFromGitHub }:
+
+bossa.overrideAttrs (attrs: rec {
+  pname = "bossa-arduino";
+  version = "1.9.1-arduino2";
+
+  src = fetchFromGitHub {
+    owner = "arduino";
+    repo = "BOSSA";
+    rev = version;
+    sha256 = "sha256-sBJ6QMd7cTClDnGCeOU0FT6IczEjqqRxCD7kef5GuY8=";
+  };
+})
diff --git a/pkgs/by-name/bo/bossa/bin2c.c b/pkgs/by-name/bo/bossa/bin2c.c
new file mode 100644
index 000000000000..f0b915de540a
--- /dev/null
+++ b/pkgs/by-name/bo/bossa/bin2c.c
@@ -0,0 +1,122 @@
+// bin2c.c
+//
+// convert a binary file into a C source vector
+//
+// THE "BEER-WARE LICENSE" (Revision 3.1415):
+// sandro AT sigala DOT it wrote this file. As long as you retain this notice you can do
+// whatever you want with this stuff.  If we meet some day, and you think this stuff is
+// worth it, you can buy me a beer in return.  Sandro Sigala
+//
+// syntax:  bin2c [-c] [-z] <input_file> <output_file>
+//
+//          -c    add the "const" keyword to definition
+//          -z    terminate the array with a zero (useful for embedded C strings)
+//
+// examples:
+//     bin2c -c myimage.png myimage_png.cpp
+//     bin2c -z sometext.txt sometext_txt.cpp
+ 
+#include <ctype.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+ 
+#ifndef PATH_MAX
+#define PATH_MAX 1024
+#endif
+ 
+int useconst = 0;
+int zeroterminated = 0;
+ 
+int myfgetc(FILE *f)
+{
+	int c = fgetc(f);
+	if (c == EOF && zeroterminated)
+	{
+		zeroterminated = 0;
+		return 0;
+	}
+	return c;
+}
+ 
+void process(const char *ifname, const char *ofname)
+{
+	FILE *ifile, *ofile;
+	ifile = fopen(ifname, "rb");
+	if (ifile == NULL)
+	{
+		fprintf(stderr, "cannot open %s for reading\n", ifname);
+		exit(1);
+	}
+	ofile = fopen(ofname, "wb");
+	if (ofile == NULL)
+	{
+		fprintf(stderr, "cannot open %s for writing\n", ofname);
+		exit(1);
+	}
+	char buf[PATH_MAX], *p;
+	const char *cp;
+	if ((cp = strrchr(ifname, '/')) != NULL)
+	{
+		++cp;
+	} else {
+		if ((cp = strrchr(ifname, '\\')) != NULL)
+			++cp;
+		else
+			cp = ifname;
+	}
+	strcpy(buf, cp);
+	for (p = buf; *p != '\0'; ++p)
+	{
+		if (!isalnum(*p))
+			*p = '_';
+	}
+	fprintf(ofile, "static %sunsigned char %s[] = {\n", useconst ? "const " : "", buf);
+	int c, col = 1;
+	while ((c = myfgetc(ifile)) != EOF)
+	{
+		if (col >= 78 - 6)
+		{
+			fputc('\n', ofile);
+			col = 1;
+		}
+		fprintf(ofile, "0x%.2x, ", c);
+		col += 6;
+	}
+	fprintf(ofile, "\n};\n");
+ 
+	fclose(ifile);
+	fclose(ofile);
+}
+ 
+void usage(void)
+{
+	fprintf(stderr, "usage: bin2c [-cz] <input_file> <output_file>\n");
+	exit(1);
+}
+ 
+int main(int argc, char **argv)
+{
+	while (argc > 3)
+	{
+		if (!strcmp(argv[1], "-c"))
+		{
+			useconst = 1;
+			--argc;
+			++argv;
+		} else if (!strcmp(argv[1], "-z"))
+		{
+			zeroterminated = 1;
+			--argc;
+			++argv;
+		} else {
+			usage();
+		}
+	}
+	if (argc != 3)
+	{
+		usage();
+	}
+	process(argv[1], argv[2]);
+	return 0;
+}
diff --git a/pkgs/by-name/bo/bossa/package.nix b/pkgs/by-name/bo/bossa/package.nix
new file mode 100644
index 000000000000..05c2d3faddfc
--- /dev/null
+++ b/pkgs/by-name/bo/bossa/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  wxGTK32,
+  libX11,
+  readline,
+  darwin,
+  fetchpatch,
+}:
+
+let
+  # BOSSA needs a "bin2c" program to embed images.
+  # Source taken from:
+  # http://wiki.wxwidgets.org/Embedding_PNG_Images-Bin2c_In_C
+  bin2c = stdenv.mkDerivation {
+    name = "bossa-bin2c";
+    src = ./bin2c.c;
+    dontUnpack = true;
+    buildPhase = "cc $src -o bin2c";
+    installPhase = "mkdir -p $out/bin; cp bin2c $out/bin/";
+  };
+
+in
+stdenv.mkDerivation rec {
+  pname = "bossa";
+  version = "1.9.1";
+
+  src = fetchFromGitHub {
+    owner = "shumatech";
+    repo = "BOSSA";
+    rev = version;
+    sha256 = "sha256-8M3MU/+Y1L6SaQ1yoC9Z27A/gGruZdopLnL1z7h7YJw=";
+  };
+
+  patches = [
+    (fetchpatch {
+      # Required for building on Darwin with clang >=15.
+      name = "pr-172-fix.patch";
+      url = "https://github.com/shumatech/BOSSA/commit/6e54973c3c758674c3d04b5e2cf12e097006f6a3.patch";
+      hash = "sha256-2lp6Ej3IfofztC1n/yHLjabn0MH4BA/CM3dsnAw8klA=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace "-arch x86_64" ""
+  '';
+
+  nativeBuildInputs = [ bin2c ];
+  buildInputs =
+    [
+      wxGTK32
+      libX11
+      readline
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.apple_sdk.frameworks.Cocoa
+    ];
+
+  makeFlags = [
+    "WXVERSION=3.2"
+    # Explicitly specify targets so they don't get stripped.
+    "bin/bossac"
+    "bin/bossash"
+    "bin/bossa"
+  ];
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp bin/bossa{c,sh,} $out/bin/
+  '';
+
+  meta = with lib; {
+    description = "Flash programming utility for Atmel's SAM family of flash-based ARM microcontrollers";
+    longDescription = ''
+      BOSSA is a flash programming utility for Atmel's SAM family of
+      flash-based ARM microcontrollers. The motivation behind BOSSA is
+      to create a simple, easy-to-use, open source utility to replace
+      Atmel's SAM-BA software. BOSSA is an acronym for Basic Open
+      Source SAM-BA Application to reflect that goal.
+    '';
+    homepage = "http://www.shumatech.com/web/products/bossa";
+    license = licenses.bsd3;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/embedded/bossa/arduino.nix b/pkgs/development/embedded/bossa/arduino.nix
deleted file mode 100644
index 519b9820278b..000000000000
--- a/pkgs/development/embedded/bossa/arduino.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{ bossa, fetchFromGitHub }:
-
-bossa.overrideAttrs (attrs: rec {
-  pname = "bossa-arduino";
-  version = "1.9.1-arduino2";
-
-  src = fetchFromGitHub {
-    owner = "arduino";
-    repo = "BOSSA";
-    rev = version;
-    sha256 = "sha256-sBJ6QMd7cTClDnGCeOU0FT6IczEjqqRxCD7kef5GuY8=";
-  };
-})
diff --git a/pkgs/development/embedded/bossa/bin2c.c b/pkgs/development/embedded/bossa/bin2c.c
deleted file mode 100644
index f0b915de540a..000000000000
--- a/pkgs/development/embedded/bossa/bin2c.c
+++ /dev/null
@@ -1,122 +0,0 @@
-// bin2c.c
-//
-// convert a binary file into a C source vector
-//
-// THE "BEER-WARE LICENSE" (Revision 3.1415):
-// sandro AT sigala DOT it wrote this file. As long as you retain this notice you can do
-// whatever you want with this stuff.  If we meet some day, and you think this stuff is
-// worth it, you can buy me a beer in return.  Sandro Sigala
-//
-// syntax:  bin2c [-c] [-z] <input_file> <output_file>
-//
-//          -c    add the "const" keyword to definition
-//          -z    terminate the array with a zero (useful for embedded C strings)
-//
-// examples:
-//     bin2c -c myimage.png myimage_png.cpp
-//     bin2c -z sometext.txt sometext_txt.cpp
- 
-#include <ctype.h>
-#include <stdio.h>
-#include <stdlib.h>
-#include <string.h>
- 
-#ifndef PATH_MAX
-#define PATH_MAX 1024
-#endif
- 
-int useconst = 0;
-int zeroterminated = 0;
- 
-int myfgetc(FILE *f)
-{
-	int c = fgetc(f);
-	if (c == EOF && zeroterminated)
-	{
-		zeroterminated = 0;
-		return 0;
-	}
-	return c;
-}
- 
-void process(const char *ifname, const char *ofname)
-{
-	FILE *ifile, *ofile;
-	ifile = fopen(ifname, "rb");
-	if (ifile == NULL)
-	{
-		fprintf(stderr, "cannot open %s for reading\n", ifname);
-		exit(1);
-	}
-	ofile = fopen(ofname, "wb");
-	if (ofile == NULL)
-	{
-		fprintf(stderr, "cannot open %s for writing\n", ofname);
-		exit(1);
-	}
-	char buf[PATH_MAX], *p;
-	const char *cp;
-	if ((cp = strrchr(ifname, '/')) != NULL)
-	{
-		++cp;
-	} else {
-		if ((cp = strrchr(ifname, '\\')) != NULL)
-			++cp;
-		else
-			cp = ifname;
-	}
-	strcpy(buf, cp);
-	for (p = buf; *p != '\0'; ++p)
-	{
-		if (!isalnum(*p))
-			*p = '_';
-	}
-	fprintf(ofile, "static %sunsigned char %s[] = {\n", useconst ? "const " : "", buf);
-	int c, col = 1;
-	while ((c = myfgetc(ifile)) != EOF)
-	{
-		if (col >= 78 - 6)
-		{
-			fputc('\n', ofile);
-			col = 1;
-		}
-		fprintf(ofile, "0x%.2x, ", c);
-		col += 6;
-	}
-	fprintf(ofile, "\n};\n");
- 
-	fclose(ifile);
-	fclose(ofile);
-}
- 
-void usage(void)
-{
-	fprintf(stderr, "usage: bin2c [-cz] <input_file> <output_file>\n");
-	exit(1);
-}
- 
-int main(int argc, char **argv)
-{
-	while (argc > 3)
-	{
-		if (!strcmp(argv[1], "-c"))
-		{
-			useconst = 1;
-			--argc;
-			++argv;
-		} else if (!strcmp(argv[1], "-z"))
-		{
-			zeroterminated = 1;
-			--argc;
-			++argv;
-		} else {
-			usage();
-		}
-	}
-	if (argc != 3)
-	{
-		usage();
-	}
-	process(argv[1], argv[2]);
-	return 0;
-}
diff --git a/pkgs/development/embedded/bossa/default.nix b/pkgs/development/embedded/bossa/default.nix
deleted file mode 100644
index 05c2d3faddfc..000000000000
--- a/pkgs/development/embedded/bossa/default.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  wxGTK32,
-  libX11,
-  readline,
-  darwin,
-  fetchpatch,
-}:
-
-let
-  # BOSSA needs a "bin2c" program to embed images.
-  # Source taken from:
-  # http://wiki.wxwidgets.org/Embedding_PNG_Images-Bin2c_In_C
-  bin2c = stdenv.mkDerivation {
-    name = "bossa-bin2c";
-    src = ./bin2c.c;
-    dontUnpack = true;
-    buildPhase = "cc $src -o bin2c";
-    installPhase = "mkdir -p $out/bin; cp bin2c $out/bin/";
-  };
-
-in
-stdenv.mkDerivation rec {
-  pname = "bossa";
-  version = "1.9.1";
-
-  src = fetchFromGitHub {
-    owner = "shumatech";
-    repo = "BOSSA";
-    rev = version;
-    sha256 = "sha256-8M3MU/+Y1L6SaQ1yoC9Z27A/gGruZdopLnL1z7h7YJw=";
-  };
-
-  patches = [
-    (fetchpatch {
-      # Required for building on Darwin with clang >=15.
-      name = "pr-172-fix.patch";
-      url = "https://github.com/shumatech/BOSSA/commit/6e54973c3c758674c3d04b5e2cf12e097006f6a3.patch";
-      hash = "sha256-2lp6Ej3IfofztC1n/yHLjabn0MH4BA/CM3dsnAw8klA=";
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace "-arch x86_64" ""
-  '';
-
-  nativeBuildInputs = [ bin2c ];
-  buildInputs =
-    [
-      wxGTK32
-      libX11
-      readline
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      darwin.apple_sdk.frameworks.Cocoa
-    ];
-
-  makeFlags = [
-    "WXVERSION=3.2"
-    # Explicitly specify targets so they don't get stripped.
-    "bin/bossac"
-    "bin/bossash"
-    "bin/bossa"
-  ];
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp bin/bossa{c,sh,} $out/bin/
-  '';
-
-  meta = with lib; {
-    description = "Flash programming utility for Atmel's SAM family of flash-based ARM microcontrollers";
-    longDescription = ''
-      BOSSA is a flash programming utility for Atmel's SAM family of
-      flash-based ARM microcontrollers. The motivation behind BOSSA is
-      to create a simple, easy-to-use, open source utility to replace
-      Atmel's SAM-BA software. BOSSA is an acronym for Basic Open
-      Source SAM-BA Application to reflect that goal.
-    '';
-    homepage = "http://www.shumatech.com/web/products/bossa";
-    license = licenses.bsd3;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 844ba5a100d6..69a117607478 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7861,10 +7861,6 @@ with pkgs;
 
   black-macchiato = with python3Packages; toPythonApplication black-macchiato;
 
-  bossa = callPackage ../development/embedded/bossa { };
-
-  bossa-arduino = callPackage ../development/embedded/bossa/arduino.nix { };
-
   buck = callPackage ../development/tools/build-managers/buck {
     python3 = python311;
   };
