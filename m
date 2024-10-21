From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pan: format with nixfmt-rfc-style
Date: Mon, 21 Oct 2024 13:46:33 +0000
Message-ID: <350245.patch.3560c8cefcd7@nixpkgs.nixlore.dev>
In-Reply-To: <350245@nixpkgs.nixlore.dev>
References: <350245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350245/commits/3560c8cefcd78801d31fb11d9ba84209edc3c3b1
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pan/package.nix | 72 +++++++++++++++++++++------------
 1 file changed, 46 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/pa/pan/package.nix b/pkgs/by-name/pa/pan/package.nix
index 4e23246a6d42..dc699fb10fe7 100644
--- a/pkgs/by-name/pa/pan/package.nix
+++ b/pkgs/by-name/pa/pan/package.nix
@@ -1,23 +1,24 @@
-{ spellChecking ? true
-, lib
-, stdenv
-, fetchFromGitLab
-, autoreconfHook
-, pkg-config
-, gtk3
-, gtkspell3
-, gmime3
-, gettext
-, intltool
-, itstool
-, libxml2
-, libnotify
-, gnutls
-, makeWrapper
-, gnupg
-, gnomeSupport ? true
-, libsecret
-, gcr
+{
+  spellChecking ? true,
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  autoreconfHook,
+  pkg-config,
+  gtk3,
+  gtkspell3,
+  gmime3,
+  gettext,
+  intltool,
+  itstool,
+  libxml2,
+  libnotify,
+  gnutls,
+  makeWrapper,
+  gnupg,
+  gnomeSupport ? true,
+  libsecret,
+  gcr,
 }:
 
 stdenv.mkDerivation rec {
@@ -32,19 +33,35 @@ stdenv.mkDerivation rec {
     hash = "sha256-gcs3TsUzZAW8PhNPMzyOfwu+2SNynjRgfxdGIfAHrpA=";
   };
 
-  nativeBuildInputs = [ autoreconfHook pkg-config gettext intltool itstool libxml2 makeWrapper ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    gettext
+    intltool
+    itstool
+    libxml2
+    makeWrapper
+  ];
 
-  buildInputs = [ gtk3 gmime3 libnotify gnutls ]
+  buildInputs =
+    [
+      gtk3
+      gmime3
+      libnotify
+      gnutls
+    ]
     ++ lib.optional spellChecking gtkspell3
-    ++ lib.optionals gnomeSupport [ libsecret gcr ];
+    ++ lib.optionals gnomeSupport [
+      libsecret
+      gcr
+    ];
 
   configureFlags = [
     "--with-dbus"
     "--with-gtk3"
     "--with-gnutls"
     "--enable-libnotify"
-  ] ++ lib.optional spellChecking "--with-gtkspell"
-  ++ lib.optional gnomeSupport "--enable-gkr";
+  ] ++ lib.optional spellChecking "--with-gtkspell" ++ lib.optional gnomeSupport "--enable-gkr";
 
   postInstall = ''
     wrapProgram $out/bin/pan --suffix PATH : ${gnupg}/bin
@@ -58,6 +75,9 @@ stdenv.mkDerivation rec {
     homepage = "http://pan.rebelbase.com/";
     maintainers = with maintainers; [ aleksana ];
     platforms = platforms.linux;
-    license = with licenses; [ gpl2Only fdl11Only ];
+    license = with licenses; [
+      gpl2Only
+      fdl11Only
+    ];
   };
 }
