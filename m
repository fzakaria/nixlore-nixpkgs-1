From: "Jeremy Baxter" <jtbx@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xsnip: init at 0-unstable-2022-08-02
Date: Fri, 26 Jan 2024 20:15:04 +0000
Message-ID: <284091.patch.f2610a71715a@nixpkgs.nixlore.dev>
In-Reply-To: <284091@nixpkgs.nixlore.dev>
References: <284091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284091/commits/f2610a71715a6f2045ce6330f820c5f29db09155
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xs/xsnip/makefile.diff  | 38 ++++++++++++++++++++
 pkgs/by-name/xs/xsnip/no-opaque.diff | 13 +++++++
 pkgs/by-name/xs/xsnip/package.nix    | 52 ++++++++++++++++++++++++++++
 3 files changed, 103 insertions(+)
 create mode 100644 pkgs/by-name/xs/xsnip/makefile.diff
 create mode 100644 pkgs/by-name/xs/xsnip/no-opaque.diff
 create mode 100644 pkgs/by-name/xs/xsnip/package.nix

diff --git a/pkgs/by-name/xs/xsnip/makefile.diff b/pkgs/by-name/xs/xsnip/makefile.diff
new file mode 100644
index 000000000000..036ca9b04a36
--- /dev/null
+++ b/pkgs/by-name/xs/xsnip/makefile.diff
@@ -0,0 +1,38 @@
+Various makefile improvements, notably the removal of the usage
+of pkg-config and the -g compiler flag. Swapped out -g for -O2.
+--- a/Makefile
++++ b/Makefile
+@@ -1,18 +1,14 @@
+-X11_CFLAGS != pkg-config --cflags x11
+-X11_LIBS != pkg-config --libs x11
+-
+-LIBPNG_CFLAGS != pkg-config --cflags libpng
+-LIBPNG_LIBS != pkg-config --libs libpng
+-
+-CC?=gcc
+-CFLAGS=-g ${X11_CFLAGS} ${LIBPNG_CFLAGS}
+-LIBS=${X11_LIBS} ${LIBPNG_LIBS}
+-DEPS=config.h 
++CC=cc
++CFLAGS=-O2
++LIBS=-lpng -lX11
++DEPS=config.h
+ OBJ=xsnip.o
+ 
+-prefix=/usr/local
+-exec_prefix=${prefix}
+-bindir=${exec_prefix}/bin
++ifeq (${OPAQUE},)
++	CFLAGS += -DOPAQUE=false
++else
++	CFLAGS += -DOPAQUE=true
++endif
+ 
+ %.o: %.c $(DEPS)
+ 	$(CC) -c -o $@ $< $(CFLAGS)
+@@ -21,4 +15,4 @@ xsnip: $(OBJ)
+ 	$(CC) -o $@ $^ $(LIBS)
+ 
+ install:
+-	cp xsnip $(bindir)
++	install -Dm755 xsnip ${DESTDIR}/bin/xsnip
diff --git a/pkgs/by-name/xs/xsnip/no-opaque.diff b/pkgs/by-name/xs/xsnip/no-opaque.diff
new file mode 100644
index 000000000000..5c0764db91ae
--- /dev/null
+++ b/pkgs/by-name/xs/xsnip/no-opaque.diff
@@ -0,0 +1,13 @@
+Remove the definition of OPAQUE in config.h so we can set it
+through the compiler's command line.
+--- a/config.h
++++ b/config.h
+@@ -13,8 +13,4 @@
+ // Cursor image during selection
+ #define CURSOR XC_crosshair
+ 
+-// If your compositor is causing the overlay to behave strangely,
+-// set this option to true. (NOTE: this feature is still experimental)
+-#define OPAQUE false
+-
+ /* ------------------------- */
diff --git a/pkgs/by-name/xs/xsnip/package.nix b/pkgs/by-name/xs/xsnip/package.nix
new file mode 100644
index 000000000000..dcf6ab94dcde
--- /dev/null
+++ b/pkgs/by-name/xs/xsnip/package.nix
@@ -0,0 +1,52 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, makeBinaryWrapper
+, libpng
+, libX11
+, xclip
+
+, opaqueMode ? true
+, saveDir ? "Pictures"
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xsnip";
+  version = "0-unstable-2022-08-02";
+
+  src = fetchFromGitHub {
+    owner = "ws-kj";
+    repo = "xsnip";
+    rev = "d477de3ed788d0d4fce9c6a30ab079035e8e3767";
+    hash = "sha256-d6CvAfG0cEVMzAzT/V91CACw4Yzp8PFuvChNnFZCEuI=";
+  };
+
+  buildInputs = [ libpng libX11 ];
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  patches = [
+    ./makefile.diff
+    ./no-opaque.diff
+  ];
+
+  buildFlags = lib.optional opaqueMode "OPAQUE=1";
+  installFlags = [ "DESTDIR=$(out)" ];
+
+  postPatch = ''
+    substituteInPlace config.h --replace-fail "Pictures" "${saveDir}"
+  '';
+
+  postInstall = ''
+    wrapProgram $out/bin/xsnip \
+      --prefix PATH : "${lib.makeBinPath [ xclip ]}"
+  '';
+
+  meta = with lib; {
+    description = "Minimal screenshot utility for X";
+    homepage = "https://github.com/ws-kj/xsnip/";
+    license = licenses.gpl3Only;
+    platforms = platforms.unix;
+    mainProgram = "xsnip";
+    maintainers = with maintainers; [ jtbx ];
+  };
+})
