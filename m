From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcpc: 20070122 -> 0.52.1
Date: Mon, 09 Jun 2025 15:38:52 +0000
Message-ID: <415347.patch.82e60e51ddf6@nixpkgs.nixlore.dev>
In-Reply-To: <415347@nixpkgs.nixlore.dev>
References: <415347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415347/commits/82e60e51ddf69c3b126dfa929ee8e4ef6f70e23a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ponceto/xcpc-emulator/blob/xcpc-0.52.1/ChangeLog

The versioning scheme changed too: this version was released 2024-09-08.

Per https://www.xcpc-emulator.net/download.html, it seems sourceforge is no
longer used. So I chose the github mirror (arbitrarily).
---
 pkgs/by-name/xc/xcpc/package.nix | 52 +++++++++++++++++---------------
 1 file changed, 28 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/xc/xcpc/package.nix b/pkgs/by-name/xc/xcpc/package.nix
index 9bcd3f531785..6955cafae837 100644
--- a/pkgs/by-name/xc/xcpc/package.nix
+++ b/pkgs/by-name/xc/xcpc/package.nix
@@ -1,39 +1,43 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  nix-update-script,
+  autoreconfHook,
+  autoconf-archive,
   pkg-config,
-  glib,
-  libXaw,
-  libX11,
-  libXext,
-  libDSKSupport ? true,
-  libdsk,
-  motifSupport ? false,
-  lesstif,
+  wrapGAppsHook3,
+  libepoxy,
 }:
 
 stdenv.mkDerivation rec {
-  version = "20070122";
+  version = "0.52.1";
   pname = "xcpc";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/xcpc/${pname}-${version}.tar.gz";
-    sha256 = "0hxsbhmyzyyrlidgg0q8izw55q0z40xrynw5a1c3frdnihj9jf7n";
+  src = fetchFromGitHub {
+    owner = "ponceto";
+    repo = "xcpc-emulator";
+    rev = "xcpc-${version}";
+    hash = "sha256-N4UfnCbebaAhx0490niMov/JqlrXt5goblWbW0ajkcc=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    autoreconfHook
+    autoconf-archive
+    wrapGAppsHook3
+    pkg-config
+  ];
 
-  buildInputs =
-    [
-      glib
-      libdsk
-      libXaw
-      libX11
-      libXext
-    ]
-    ++ lib.optional libDSKSupport libdsk
-    ++ lib.optional motifSupport lesstif;
+  buildInputs = [ libepoxy ];
+
+  passthru.updateScript = nix-update-script { };
+
+  postInstall = ''
+    substituteInPlace $out/share/applications/xcpc.desktop --replace-fail \
+      "$out/bin/" ""
+    substituteInPlace $out/share/applications/xcpc.desktop --replace-fail \
+      "$out/share/pixmaps/" ""
+  '';
 
   meta = with lib; {
     description = "Portable Amstrad CPC 464/664/6128 emulator written in C";
