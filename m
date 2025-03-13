From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] firewalld: avoid autoreconfHook
Date: Thu, 13 Mar 2025 06:08:06 +0000
Message-ID: <389437.patch.448091b05cac@nixpkgs.nixlore.dev>
In-Reply-To: <389437@nixpkgs.nixlore.dev>
References: <389437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389437/commits/448091b05cacb5a1e85bff718568d4da58d75e7a
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Run autogen.sh to properly create i18n and l10n files.
---
 pkgs/by-name/fi/firewalld/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/firewalld/package.nix b/pkgs/by-name/fi/firewalld/package.nix
index bd112bbda6be..c71515ccec25 100644
--- a/pkgs/by-name/fi/firewalld/package.nix
+++ b/pkgs/by-name/fi/firewalld/package.nix
@@ -2,7 +2,8 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  autoreconfHook,
+  autoconf,
+  automake,
   bash,
   docbook_xml_dtd_42,
   docbook-xsl-nons,
@@ -67,7 +68,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs =
     [
-      autoreconfHook
+      autoconf
+      automake
       docbook_xml_dtd_42
       docbook-xsl-nons
       glib
@@ -94,6 +96,10 @@ stdenv.mkDerivation rec {
       pythonPath
     ];
 
+  preConfigure = ''
+    ./autogen.sh
+  '';
+
   dontWrapGApps = true;
 
   preFixup = lib.optionalString withGui ''
