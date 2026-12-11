From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] apache-jena-fuseki: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:05:35 +0000
Message-ID: <600993.patch.5ade5a5aa7f8@nixpkgs.nixlore.dev>
In-Reply-To: <600993@nixpkgs.nixlore.dev>
References: <600993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600993/commits/5ade5a5aa7f8c7f7c33b6d75554998729f4d8714
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-jena-fuseki/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ap/apache-jena-fuseki/package.nix b/pkgs/by-name/ap/apache-jena-fuseki/package.nix
index 7546db4358b7..105d668d08bd 100644
--- a/pkgs/by-name/ap/apache-jena-fuseki/package.nix
+++ b/pkgs/by-name/ap/apache-jena-fuseki/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   jre,
   coreutils,
   which,
@@ -19,10 +20,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-GcwXcLVM2txPC+kkHjEIpqK9dTkQEN9Jkka0EaJRO7Q=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
   ];
 
+  buildInputs = [
+    bashNonInteractive # Shebangs of fuseki, fuseki-backup and fuseki-server
+  ];
+
   installPhase = ''
     cp -r . "$out"
     chmod +x $out/fuseki
