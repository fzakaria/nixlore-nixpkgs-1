From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apacheHttpdPackages.mod_jk: reformat with nixfmt-rfc-style
Date: Sun, 25 Aug 2024 10:06:54 +0000
Message-ID: <337216.patch.51b2714417a4@nixpkgs.nixlore.dev>
In-Reply-To: <337216@nixpkgs.nixlore.dev>
References: <337216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337216/commits/51b2714417a45f7682ae9aab354aec3cd53b34bb
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../http/apache-modules/mod_jk/default.nix    | 20 +++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/http/apache-modules/mod_jk/default.nix b/pkgs/servers/http/apache-modules/mod_jk/default.nix
index fd66cd09fb51..b1134f7d3f3c 100644
--- a/pkgs/servers/http/apache-modules/mod_jk/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_jk/default.nix
@@ -1,4 +1,11 @@
-{ lib, stdenv, autoreconfHook, fetchFromGitHub, apacheHttpd, jdk }:
+{
+  lib,
+  stdenv,
+  apacheHttpd,
+  autoreconfHook,
+  fetchFromGitHub,
+  jdk,
+}:
 
 stdenv.mkDerivation rec {
   pname = "mod_jk";
@@ -11,19 +18,20 @@ stdenv.mkDerivation rec {
     hash = "sha256-hlwlx7Sb4oeZIzHQYOC3e9xEZK9u6ZG8Q2U/XdKMe3U=";
   };
 
+  sourceRoot = "${src.name}/native";
+
   nativeBuildInputs = [ autoreconfHook ];
 
-  buildInputs = [ apacheHttpd jdk ];
+  buildInputs = [
+    apacheHttpd
+    jdk
+  ];
 
   configureFlags = [
     "--with-apxs=${apacheHttpd.dev}/bin/apxs"
     "--with-java-home=${jdk}"
   ];
 
-  setSourceRoot = ''
-    sourceRoot=$(echo */native)
-  '';
-
   installPhase = ''
     runHook preInstall
 
