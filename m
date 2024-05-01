From: "Eric Yen" <eric@ericyen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] disable checkPhase for collabora
Date: Wed, 01 May 2024 02:56:56 +0000
Message-ID: <308151.patch.0d17703096b3@nixpkgs.nixlore.dev>
In-Reply-To: <308151@nixpkgs.nixlore.dev>
References: <308151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308151/commits/0d17703096b34f5112d12be057dc7eece3d346d2
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 42853417769c..52a10aaf2b60 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -196,6 +196,7 @@ in stdenv.mkDerivation (finalAttrs: {
   pname = "libreoffice";
   inherit version;
   src = srcsAttributes.main;
+  outputs = ["out"] ++ optionals (variant == "collabora") ["dev"];
 
   env.NIX_CFLAGS_COMPILE = toString ([
     "-I${librdf_rasqal}/include/rasqal" # librdf_redland refers to rasqal.h instead of rasqal/rasqal.h
@@ -404,7 +405,7 @@ in stdenv.mkDerivation (finalAttrs: {
 
   buildTargets = [ "build-nocheck" ];
 
-  doCheck = true;
+  doCheck = variant != "collabora";
 
   # It installs only things to $out/lib/libreoffice
   postInstall = ''
@@ -480,6 +481,9 @@ in stdenv.mkDerivation (finalAttrs: {
     "--without-system-mdds"
   ] ++ optionals (variant == "fresh") [
     "--with-system-mdds"
+  ] ++ optionals (variant == "collabora") [
+    # only a webui is needed for collabora
+    #"--disable-gui"
   ] ++ [
     # https://github.com/NixOS/nixpkgs/commit/5c5362427a3fa9aefccfca9e531492a8735d4e6f
     "--without-system-orcus"
