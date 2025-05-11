From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libndctl: 79 -> 81
Date: Sun, 11 May 2025 07:22:44 +0000
Message-ID: <406092.patch.e7ddf711a7d5@nixpkgs.nixlore.dev>
In-Reply-To: <406092@nixpkgs.nixlore.dev>
References: <406092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406092/commits/e7ddf711a7d5fc62219cb6e5abbd8fb66f31dc50
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pmem/ndctl/compare/v79...v81
---
 pkgs/by-name/li/libndctl/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libndctl/package.nix b/pkgs/by-name/li/libndctl/package.nix
index 61d0704897b9..4551b80eaa4f 100644
--- a/pkgs/by-name/li/libndctl/package.nix
+++ b/pkgs/by-name/li/libndctl/package.nix
@@ -12,17 +12,19 @@
   kmod,
   udev,
   util-linux,
+  libtracefs,
+  libtraceevent,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libndctl";
-  version = "79";
+  version = "81";
 
   src = fetchFromGitHub {
     owner = "pmem";
     repo = "ndctl";
-    rev = "v${version}";
-    sha256 = "sha256-gG1Rz5AtDLzikGFr8A3l25ypd+VoLw2oWjszy9ogDLk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-geOfaI5XehucLanNS8KTIyOAXOS5YSjs61hfrWbmqSs=";
   };
 
   patches = lib.optionals (!stdenv.hostPlatform.isGnu) [
@@ -52,12 +54,13 @@ stdenv.mkDerivation rec {
     kmod
     udev
     util-linux
+    libtracefs
+    libtraceevent
   ];
 
   mesonFlags = [
     (lib.mesonOption "rootprefix" "${placeholder "out"}")
     (lib.mesonOption "sysconfdir" "${placeholder "out"}/etc/ndctl.conf.d")
-    (lib.mesonEnable "libtracefs" false)
     # Use asciidoctor due to xmlto errors
     (lib.mesonEnable "asciidoctor" true)
     (lib.mesonEnable "systemd" false)
@@ -70,7 +73,7 @@ stdenv.mkDerivation rec {
     substituteInPlace git-version --replace-fail /bin/bash ${stdenv.shell}
     substituteInPlace git-version-gen --replace-fail /bin/sh ${stdenv.shell}
 
-    echo "m4_define([GIT_VERSION], [${version}])" > version.m4;
+    echo "m4_define([GIT_VERSION], [${finalAttrs.version}])" > version.m4;
   '';
 
   meta = {
@@ -80,4 +83,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ thoughtpolice ];
     platforms = lib.platforms.linux;
   };
-}
+})
