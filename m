From: "oxalica" <oxalicc@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsecret: use python3Packages instead of python3.pkgs to fix cross compilation
Date: Wed, 09 Oct 2024 08:12:54 +0000
Message-ID: <347441.patch.560391729239@nixpkgs.nixlore.dev>
In-Reply-To: <347441@nixpkgs.nixlore.dev>
References: <347441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347441/commits/560391729239bba7adadedcf7093120dae45f19b
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/NixOS/nixpkgs/issues/211340
---
 pkgs/by-name/li/libsecret/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libsecret/package.nix b/pkgs/by-name/li/libsecret/package.nix
index 8ae0754a0abd..69eb32a8c95c 100644
--- a/pkgs/by-name/li/libsecret/package.nix
+++ b/pkgs/by-name/li/libsecret/package.nix
@@ -9,6 +9,7 @@
 , gettext
 , libxslt
 , python3
+, python3Packages
 , docbook-xsl-nons
 , docbook_xml_dtd_42
 , libgcrypt
@@ -72,8 +73,8 @@ stdenv.mkDerivation rec {
 
   nativeCheckInputs = [
     python3
-    python3.pkgs.dbus-python
-    python3.pkgs.pygobject3
+    python3Packages.dbus-python
+    python3Packages.pygobject3
     dbus
     gjs
   ];
