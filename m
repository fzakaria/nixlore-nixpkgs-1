From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tightvnc: drop, marked insecure 3 years ago
Date: Thu, 22 Aug 2024 19:40:46 +0000
Message-ID: <336605.patch.8caa26332d92@nixpkgs.nixlore.dev>
In-Reply-To: <336605@nixpkgs.nixlore.dev>
References: <336605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336605/commits/8caa26332d9291d1facfa987c4cd54b4c82b9f20
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent versions of TightVNC are only compatible with Windows.
---
 .../tightvnc/1.3.10-CVE-2019-15678.patch      |  18 ---
 .../tightvnc/1.3.10-CVE-2019-15679.patch      |  19 ---
 .../tightvnc/1.3.10-CVE-2019-15680.patch      |  16 ---
 .../admin/tightvnc/1.3.10-CVE-2019-8287.patch |  14 ---
 pkgs/tools/admin/tightvnc/default.nix         | 116 ------------------
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   5 -
 7 files changed, 1 insertion(+), 188 deletions(-)
 delete mode 100644 pkgs/tools/admin/tightvnc/1.3.10-CVE-2019-15678.patch
 delete mode 100644 pkgs/tools/admin/tightvnc/1.3.10-CVE-2019-15679.patch
 delete mode 100644 pkgs/tools/admin/tightvnc/1.3.10-CVE-2019-15680.patch
 delete mode 100644 pkgs/tools/admin/tightvnc/1.3.10-CVE-2019-8287.patch
 delete mode 100644 pkgs/tools/admin/tightvnc/default.nix

diff --git a/pkgs/tools/admin/tightvnc/1.3.10-CVE-2019-15678.patch b/pkgs/tools/admin/tightvnc/1.3.10-CVE-2019-15678.patch
deleted file mode 100644
index cd65d2fb5dd9..000000000000
--- a/pkgs/tools/admin/tightvnc/1.3.10-CVE-2019-15678.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-Adapted from https://github.com/LibVNC/libvncserver/commit/c5ba3fee85a7ecbbca1df5ffd46d32b92757bc2a
-diff --git a/vncviewer/rfbproto.c b/vncviewer/rfbproto.c
-index 04b0230..47a6863 100644
---- a/vncviewer/rfbproto.c
-+++ b/vncviewer/rfbproto.c
-@@ -1217,6 +1217,12 @@ HandleRFBServerMessage()
-     if (serverCutText)
-       free(serverCutText);
- 
-+    if (msg.sct.length > 1<<20) {
-+      fprintf(stderr,"Ignoring too big cut text length sent by server: %u B > 1 MB\n",
-+              (unsigned int)msg.sct.length);
-+      return False;
-+    }
-+
-     serverCutText = malloc(msg.sct.length+1);
- 
-     if (!ReadFromRFBServer(serverCutText, msg.sct.length))
diff --git a/pkgs/tools/admin/tightvnc/1.3.10-CVE-2019-15679.patch b/pkgs/tools/admin/tightvnc/1.3.10-CVE-2019-15679.patch
deleted file mode 100644
index 6d7b3e89e0c4..000000000000
--- a/pkgs/tools/admin/tightvnc/1.3.10-CVE-2019-15679.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-Adapted from https://github.com/LibVNC/libvncserver/commit/c2c4b81e6cb3b485fb1ec7ba9e7defeb889f6ba7
-diff --git a/vncviewer/rfbproto.c b/vncviewer/rfbproto.c
-index 04b0230..bd11b54 100644
---- a/vncviewer/rfbproto.c
-+++ b/vncviewer/rfbproto.c
-@@ -303,7 +303,12 @@ InitialiseRFBConnection(void)
-   si.format.blueMax = Swap16IfLE(si.format.blueMax);
-   si.nameLength = Swap32IfLE(si.nameLength);
- 
--  /* FIXME: Check arguments to malloc() calls. */
-+  if (si.nameLength > 1<<20) {
-+    fprintf(stderr, "Too big desktop name length sent by server: %lu B > 1 MB\n",
-+            (unsigned long)si.nameLength);
-+    return False;
-+  }
-+
-   desktopName = malloc(si.nameLength + 1);
-   if (!desktopName) {
-     fprintf(stderr, "Error allocating memory for desktop name, %lu bytes\n",
diff --git a/pkgs/tools/admin/tightvnc/1.3.10-CVE-2019-15680.patch b/pkgs/tools/admin/tightvnc/1.3.10-CVE-2019-15680.patch
deleted file mode 100644
index 7426a2b58b10..000000000000
--- a/pkgs/tools/admin/tightvnc/1.3.10-CVE-2019-15680.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/vncviewer/zlib.c b/vncviewer/zlib.c
-index 80c4eee..76998d8 100644
---- a/vncviewer/zlib.c
-+++ b/vncviewer/zlib.c
-@@ -55,6 +55,11 @@ HandleZlibBPP (int rx, int ry, int rw, int rh)
-     raw_buffer_size = (( rw * rh ) * ( BPP / 8 ));
-     raw_buffer = (char*) malloc( raw_buffer_size );
- 
-+    if ( raw_buffer == NULL ) {
-+      fprintf(stderr,
-+              "couldn't allocate raw_buffer in HandleZlibBPP");
-+      return False;
-+    }
-   }
- 
-   if (!ReadFromRFBServer((char *)&hdr, sz_rfbZlibHeader))
diff --git a/pkgs/tools/admin/tightvnc/1.3.10-CVE-2019-8287.patch b/pkgs/tools/admin/tightvnc/1.3.10-CVE-2019-8287.patch
deleted file mode 100644
index 5bfd1b9ea87f..000000000000
--- a/pkgs/tools/admin/tightvnc/1.3.10-CVE-2019-8287.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-Adapted from https://github.com/LibVNC/libvncserver/commit/7b1ef0ffc4815cab9a96c7278394152bdc89dc4d
-diff --git a/vncviewer/corre.c b/vncviewer/corre.c
-index c846a10..a4c272d 100644
---- a/vncviewer/corre.c
-+++ b/vncviewer/corre.c
-@@ -56,7 +56,7 @@ HandleCoRREBPP (int rx, int ry, int rw, int rh)
-     XChangeGC(dpy, gc, GCForeground, &gcv);
-     XFillRectangle(dpy, desktopWin, gc, rx, ry, rw, rh);
- 
--    if (!ReadFromRFBServer(buffer, hdr.nSubrects * (4 + (BPP / 8))))
-+    if (hdr.nSubrects > BUFFER_SIZE / (4 + (BPP / 8)) || !ReadFromRFBServer(buffer, hdr.nSubrects * (4 + (BPP / 8))))
- 	return False;
- 
-     ptr = (CARD8 *)buffer;
diff --git a/pkgs/tools/admin/tightvnc/default.nix b/pkgs/tools/admin/tightvnc/default.nix
deleted file mode 100644
index 418081626d6a..000000000000
--- a/pkgs/tools/admin/tightvnc/default.nix
+++ /dev/null
@@ -1,116 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, zlib
-, libjpeg
-, imake
-, gccmakedep
-, libXaw
-, libXext
-, libXmu
-, libXp
-, libXpm
-, perl
-, xauth
-, fontDirectories
-, openssh
-}:
-
-stdenv.mkDerivation rec {
-  pname = "tightvnc";
-  version = "1.3.10";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/vnc-tight/tightvnc-${version}_unixsrc.tar.bz2";
-    sha256 = "f48c70fea08d03744ae18df6b1499976362f16934eda3275cead87baad585c0d";
-  };
-
-  patches = [
-    ./1.3.10-CVE-2019-15678.patch
-    ./1.3.10-CVE-2019-15679.patch
-    ./1.3.10-CVE-2019-15680.patch
-    ./1.3.10-CVE-2019-8287.patch
-  ];
-
-  # for the builder script
-  inherit fontDirectories;
-
-  hardeningDisable = [ "format" ];
-
-  buildInputs = [
-    zlib
-    libjpeg
-    imake
-    gccmakedep
-    libXaw
-    libXext
-    libXmu
-    libXp
-    libXpm
-    xauth
-    openssh
-  ];
-
-  postPatch = ''
-    fontPath=
-    for i in $fontDirectories; do
-      for j in $(find $i -name fonts.dir); do
-        addToSearchPathWithCustomDelimiter "," fontPath $(dirname $j)
-      done
-    done
-
-    sed -i "s@/usr/bin/ssh@${openssh}/bin/ssh@g" vncviewer/vncviewer.h
-
-    sed -e 's@/usr/bin/perl@${perl}/bin/perl@' \
-        -e 's@unix/:7100@'$fontPath'@' \
-        -i vncserver
-
-    sed -e 's@.* CppCmd .*@#define CppCmd		cpp@' -i Xvnc/config/cf/linux.cf
-    sed -e 's@.* CppCmd .*@#define CppCmd		cpp@' -i Xvnc/config/cf/Imake.tmpl
-    sed -i \
-        -e 's@"uname","xauth","Xvnc","vncpasswd"@"uname","Xvnc","vncpasswd"@g' \
-        -e "s@\<xauth\>@${xauth}/bin/xauth@g" \
-        vncserver
-  '';
-
-  preInstall = ''
-    mkdir -p $out/bin
-    mkdir -p $out/share/man/man1
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    ./vncinstall $out/bin $out/share/man
-
-    runHook postInstall
-  '';
-
-  postInstall = ''
-    # fix HTTP client:
-    mkdir -p $out/share/tightvnc
-    cp -r classes $out/share/tightvnc
-    substituteInPlace $out/bin/vncserver \
-      --replace /usr/local/vnc/classes $out/share/tightvnc/classes
-  '';
-
-  meta = {
-    license = lib.licenses.gpl2Plus;
-    homepage = "https://vnc-tight.sourceforge.net/";
-    description = "Improved version of VNC";
-
-    longDescription = ''
-      TightVNC is an improved version of VNC, the great free
-      remote-desktop tool. The improvements include bandwidth-friendly
-      "tight" encoding, file transfers in the Windows version, enhanced
-      GUI, many bugfixes, and more.
-    '';
-
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-
-    knownVulnerabilities = [ "CVE-2021-42785" ];
-    # Unfortunately, upstream doesn't maintain the 1.3 branch anymore, and the
-    # new 2.x branch is substantially different (requiring either Windows or Java)
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 174e39be5701..59ec1a1fa2f3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1474,6 +1474,7 @@ mapAliases ({
   invalidateFetcherByDrvHash = testers.invalidateFetcherByDrvHash; # Added 2022-05-05
   timescale-prometheus = promscale; # Added 2020-09-29
   tinygltf = throw "TinyglTF has been embedded in draco due to lack of other users and compatibility breaks."; # Added 2023-06-25
+  tightvnc = throw "'tightvnc' has been removed as the version 1.3 is not maintained upstream anymore and is insecure"; # Added 2024-08-22
   tixati = throw "'tixati' has been removed from nixpkgs as it is unfree and unmaintained"; # Added 2023-03-17
   tkcvs = tkrev; # Added 2022-03-07
   tokodon = plasma5Packages.tokodon;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 80a71f731b9d..8e518c51fe37 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13960,11 +13960,6 @@ with pkgs;
 
   tigervnc = callPackage ../tools/admin/tigervnc { };
 
-  tightvnc = callPackage ../tools/admin/tightvnc {
-    fontDirectories = [ xorg.fontadobe75dpi xorg.fontmiscmisc xorg.fontcursormisc
-      xorg.fontbhlucidatypewriter75dpi ];
-  };
-
   time = callPackage ../tools/misc/time { };
 
   tweet-hs = haskell.lib.compose.justStaticExecutables haskellPackages.tweet-hs;
