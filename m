From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] abcde: move to by-name
Date: Sun, 11 May 2025 00:35:49 +0000
Message-ID: <406018.patch.d847c941b7b3@nixpkgs.nixlore.dev>
In-Reply-To: <406018@nixpkgs.nixlore.dev>
References: <406018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406018/commits/d847c941b7b33b5e0b92d4aed5a47cece01e9241
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/abcde/default.nix | 88 -----------------------
 pkgs/by-name/ab/abcde/package.nix         | 88 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 88 insertions(+), 90 deletions(-)
 delete mode 100644 pkgs/applications/audio/abcde/default.nix
 create mode 100644 pkgs/by-name/ab/abcde/package.nix

diff --git a/pkgs/applications/audio/abcde/default.nix b/pkgs/applications/audio/abcde/default.nix
deleted file mode 100644
index 517ddd6539e3..000000000000
--- a/pkgs/applications/audio/abcde/default.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libcdio-paranoia,
-  cddiscid,
-  wget,
-  which,
-  vorbis-tools,
-  id3v2,
-  python3Packages,
-  lame,
-  flac,
-  glyr,
-  perlPackages,
-  makeWrapper,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "abcde";
-  version = "2.9.3";
-
-  src = fetchurl {
-    url = "https://abcde.einval.com/download/abcde-${finalAttrs.version}.tar.gz";
-    hash = "sha256-BGzQu6eN1LvcvPgv5iWGXGDfNaAFSC3hOmaZxaO4MSQ=";
-  };
-
-  # FIXME: This package does not support `distmp3', `eject', etc.
-
-  configurePhase = ''
-    sed -i "s|^[[:blank:]]*prefix *=.*$|prefix = $out|g ;
-            s|^[[:blank:]]*etcdir *=.*$|etcdir = $out/etc|g ;
-            s|^[[:blank:]]*INSTALL *=.*$|INSTALL = install -c|g" \
-      "Makefile";
-
-    echo 'CDPARANOIA=${lib.getExe libcdio-paranoia}' >>abcde.conf
-    echo CDROMREADERSYNTAX=cdparanoia >>abcde.conf
-
-    substituteInPlace "abcde" \
-      --replace "/etc/abcde.conf" "$out/etc/abcde.conf"
-  '';
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildInputs = with perlPackages; [
-    perl
-    MusicBrainz
-    MusicBrainzDiscID
-    IOSocketSSL
-  ];
-
-  installFlags = [ "sysconfdir=$(out)/etc" ];
-
-  postFixup = ''
-    for cmd in abcde cddb-tool abcde-musicbrainz-tool; do
-      wrapProgram "$out/bin/$cmd" \
-        --prefix PERL5LIB : "$PERL5LIB" \
-        --prefix PATH ":" ${
-          lib.makeBinPath [
-            "$out"
-            which
-            libcdio-paranoia
-            cddiscid
-            wget
-            vorbis-tools
-            id3v2
-            python3Packages.eyed3
-            lame
-            flac
-            glyr
-          ]
-        }
-    done
-  '';
-
-  meta = {
-    homepage = "http://abcde.einval.com/wiki/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-    description = "Command-line audio CD ripper";
-    longDescription = ''
-      abcde is a front-end command-line utility (actually, a shell
-      script) that grabs tracks off a CD, encodes them to
-      Ogg/Vorbis, MP3, FLAC, Ogg/Speex and/or MPP/MP+ (Musepack)
-      format, and tags them, all in one go.
-    '';
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/ab/abcde/package.nix b/pkgs/by-name/ab/abcde/package.nix
new file mode 100644
index 000000000000..517ddd6539e3
--- /dev/null
+++ b/pkgs/by-name/ab/abcde/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libcdio-paranoia,
+  cddiscid,
+  wget,
+  which,
+  vorbis-tools,
+  id3v2,
+  python3Packages,
+  lame,
+  flac,
+  glyr,
+  perlPackages,
+  makeWrapper,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "abcde";
+  version = "2.9.3";
+
+  src = fetchurl {
+    url = "https://abcde.einval.com/download/abcde-${finalAttrs.version}.tar.gz";
+    hash = "sha256-BGzQu6eN1LvcvPgv5iWGXGDfNaAFSC3hOmaZxaO4MSQ=";
+  };
+
+  # FIXME: This package does not support `distmp3', `eject', etc.
+
+  configurePhase = ''
+    sed -i "s|^[[:blank:]]*prefix *=.*$|prefix = $out|g ;
+            s|^[[:blank:]]*etcdir *=.*$|etcdir = $out/etc|g ;
+            s|^[[:blank:]]*INSTALL *=.*$|INSTALL = install -c|g" \
+      "Makefile";
+
+    echo 'CDPARANOIA=${lib.getExe libcdio-paranoia}' >>abcde.conf
+    echo CDROMREADERSYNTAX=cdparanoia >>abcde.conf
+
+    substituteInPlace "abcde" \
+      --replace "/etc/abcde.conf" "$out/etc/abcde.conf"
+  '';
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = with perlPackages; [
+    perl
+    MusicBrainz
+    MusicBrainzDiscID
+    IOSocketSSL
+  ];
+
+  installFlags = [ "sysconfdir=$(out)/etc" ];
+
+  postFixup = ''
+    for cmd in abcde cddb-tool abcde-musicbrainz-tool; do
+      wrapProgram "$out/bin/$cmd" \
+        --prefix PERL5LIB : "$PERL5LIB" \
+        --prefix PATH ":" ${
+          lib.makeBinPath [
+            "$out"
+            which
+            libcdio-paranoia
+            cddiscid
+            wget
+            vorbis-tools
+            id3v2
+            python3Packages.eyed3
+            lame
+            flac
+            glyr
+          ]
+        }
+    done
+  '';
+
+  meta = {
+    homepage = "http://abcde.einval.com/wiki/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ ];
+    description = "Command-line audio CD ripper";
+    longDescription = ''
+      abcde is a front-end command-line utility (actually, a shell
+      script) that grabs tracks off a CD, encodes them to
+      Ogg/Vorbis, MP3, FLAC, Ogg/Speex and/or MPP/MP+ (Musepack)
+      format, and tags them, all in one go.
+    '';
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6b39ed6181f0..d7c5612124c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11898,8 +11898,6 @@ with pkgs;
     patches = config."2bwm".patches or [ ];
   };
 
-  abcde = callPackage ../applications/audio/abcde { };
-
   acd-cli = callPackage ../applications/networking/sync/acd_cli {
     inherit (python3Packages)
       buildPythonApplication
