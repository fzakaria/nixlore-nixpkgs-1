From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vdr-epgsearch: 2.4.2 -> 2.4.3
Date: Sat, 02 Nov 2024 10:45:54 +0000
Message-ID: <353084.patch.4986f2e59427@nixpkgs.nixlore.dev>
In-Reply-To: <353084@nixpkgs.nixlore.dev>
References: <353084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353084/commits/4986f2e594270b5cd6d6b84a9e859da4298d1b85
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/vdr/epgsearch/default.nix           | 61 +++++++++++++++++++
 pkgs/applications/video/vdr/plugins.nix       | 56 ++---------------
 2 files changed, 65 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/applications/video/vdr/epgsearch/default.nix

diff --git a/pkgs/applications/video/vdr/epgsearch/default.nix b/pkgs/applications/video/vdr/epgsearch/default.nix
new file mode 100644
index 000000000000..208ce7fb953f
--- /dev/null
+++ b/pkgs/applications/video/vdr/epgsearch/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  vdr,
+  util-linux,
+  groff,
+  perl,
+  pcre,
+}:
+stdenv.mkDerivation rec {
+  pname = "vdr-epgsearch";
+  version = "2.4.3";
+
+  src = fetchFromGitHub {
+    repo = "vdr-plugin-epgsearch";
+    owner = "vdr-projects";
+    sha256 = "sha256-hOMISobeEt/jB4/18t5ZeN+EcPHhm8Jz8Kar72KYS3E=";
+    rev = "v${version}";
+  };
+
+  postPatch = ''
+    for f in *.sh; do
+      patchShebangs "$f"
+    done
+  '';
+
+  nativeBuildInputs = [
+    perl # for pod2man and pos2html
+    util-linux
+    groff
+  ];
+
+  buildInputs = [
+    vdr
+    pcre
+  ];
+
+  buildFlags = [
+    "SENDMAIL="
+    "REGEXLIB=pcre"
+  ];
+
+  installFlags = [
+    "DESTDIR=$(out)"
+  ];
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  meta = {
+    inherit (src.meta) homepage;
+    description = "Searchtimer and replacement of the VDR program menu";
+    mainProgram = "createcats";
+    maintainers = [ lib.maintainers.ck3d ];
+    license = lib.licenses.gpl2;
+    inherit (vdr.meta) platforms;
+  };
+}
diff --git a/pkgs/applications/video/vdr/plugins.nix b/pkgs/applications/video/vdr/plugins.nix
index a0d12156f774..ef497d5a8c9e 100644
--- a/pkgs/applications/video/vdr/plugins.nix
+++ b/pkgs/applications/video/vdr/plugins.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, vdr, fetchFromGitHub
-, graphicsmagick, pcre
-, boost, libgcrypt, perl, util-linux, groff, ncurses
+, graphicsmagick
+, boost, libgcrypt, ncurses
 , callPackage
 }: let
   mkPlugin = name: stdenv.mkDerivation {
@@ -12,6 +12,8 @@
   };
 in {
 
+  epgsearch = callPackage ./epgsearch {};
+
   markad = callPackage ./markad {};
 
   nopacity = callPackage ./nopacity {};
@@ -57,56 +59,6 @@ in {
 
   };
 
-  epgsearch = stdenv.mkDerivation rec {
-    pname = "vdr-epgsearch";
-    version = "2.4.2";
-
-    src = fetchFromGitHub {
-      repo = "vdr-plugin-epgsearch";
-      owner = "vdr-projects";
-      sha256 = "sha256-C+WSdGTnDBTWLvpjG5GBaK8pYbht431nL5iaL/a0H4Y=";
-      rev = "v${version}";
-    };
-
-    postPatch = ''
-      for f in *.sh; do
-        patchShebangs "$f"
-      done
-    '';
-
-    nativeBuildInputs = [
-      perl # for pod2man and pos2html
-      util-linux
-      groff
-    ];
-
-    buildInputs = [
-      vdr
-      pcre
-    ];
-
-    buildFlags = [
-      "SENDMAIL="
-      "REGEXLIB=pcre"
-    ];
-
-    installFlags = [
-      "DESTDIR=$(out)"
-    ];
-
-    outputs = [ "out" "man" ];
-
-    meta = with lib; {
-      inherit (src.meta) homepage;
-      description = "Searchtimer and replacement of the VDR program menu";
-      mainProgram = "createcats";
-      maintainers = [ maintainers.ck3d ];
-      license = licenses.gpl2;
-      inherit (vdr.meta) platforms;
-    };
-
-  };
-
   vnsiserver = stdenv.mkDerivation rec {
     pname = "vdr-vnsiserver";
     version = "1.8.3";
