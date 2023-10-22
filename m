From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mate.libmateweather: explicitly add glib, libxml2
Date: Sun, 22 Oct 2023 12:34:40 +0000
Message-ID: <262735.patch.6abcbf075032@nixpkgs.nixlore.dev>
In-Reply-To: <262735@nixpkgs.nixlore.dev>
References: <262735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262735/commits/6abcbf075032f9997b6ee5d5e9c76dd659f85944
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(adjusted from commit 0e0b2fb549c02a48c29c3ad72a3b1e59db0a23ed, but does not set strictDeps)
---
 pkgs/desktops/mate/libmateweather/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/desktops/mate/libmateweather/default.nix b/pkgs/desktops/mate/libmateweather/default.nix
index 91223601dc4d..66b56c0db3ab 100644
--- a/pkgs/desktops/mate/libmateweather/default.nix
+++ b/pkgs/desktops/mate/libmateweather/default.nix
@@ -3,6 +3,8 @@
 , fetchurl
 , pkg-config
 , gettext
+, glib
+, libxml2
 , gtk3
 , libsoup
 , tzdata
@@ -21,6 +23,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     gettext
+    glib # glib-compile-schemas
+    libxml2 # xmllint
   ];
 
   buildInputs = [
