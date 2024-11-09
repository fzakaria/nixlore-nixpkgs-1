From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] open-isns: 0.102 -> 0.103
Date: Sat, 09 Nov 2024 16:15:14 +0000
Message-ID: <354804.patch.c91af3b51c48@nixpkgs.nixlore.dev>
In-Reply-To: <354804@nixpkgs.nixlore.dev>
References: <354804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354804/commits/c91af3b51c481cbef61476e42d960045d0db390d
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

switch to meson/ninja builds and fix split output

openiscsi: fix open-isns input
---
 pkgs/by-name/op/open-isns/package.nix | 22 +++++++++++++++-------
 pkgs/by-name/op/openiscsi/package.nix |  2 +-
 2 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/op/open-isns/package.nix b/pkgs/by-name/op/open-isns/package.nix
index 7afe13eea86a..8f892f19ff2c 100644
--- a/pkgs/by-name/op/open-isns/package.nix
+++ b/pkgs/by-name/op/open-isns/package.nix
@@ -1,24 +1,32 @@
-{ lib, stdenv, openssl, fetchFromGitHub }:
+{ lib, stdenv, pkg-config, meson, ninja, openssl, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
   pname = "open-isns";
-  version = "0.102";
+  version = "0.103";
 
   src = fetchFromGitHub {
     owner = "open-iscsi";
     repo = "open-isns";
     rev = "v${version}";
-    sha256 = "sha256-Vz6VqqvEr0f8AdN9NcVnruapswmoOgvAXxXSfrM3yRA=";
+    sha256 = "sha256-buqQMsoxRCbWiBDq0XAg93J7bjbdxeIernV8sDVxCAA=";
   };
 
+  # The location of /var/lib is not made configurable in the meson.build file
+  postPatch = ''
+    substituteInPlace meson.build \
+        --replace-fail "/var/lib" "$out/var/lib" \
+  '';
+
+  nativeBuildInputs = [ meson ninja pkg-config ];
   propagatedBuildInputs = [ openssl ];
-  outputs = [ "out" "lib" ];
-  outputInclude = "lib";
+  outputs = [ "out" "lib" "dev" "man" ];
 
   configureFlags = [ "--enable-shared" ];
 
-  installFlags = [ "etcdir=$(out)/etc" "vardir=$(out)/var/lib/isns" ];
-  installTargets = [ "install" "install_hdrs" "install_lib" ];
+  mesonFlags = [
+    "-Dslp=disabled" # openslp is not maintained and labeled unsafe
+    "-Dsystemddir=${placeholder "out"}/lib/systemd"
+  ];
 
   meta = with lib; {
     description = "iSNS server and client for Linux";
diff --git a/pkgs/by-name/op/openiscsi/package.nix b/pkgs/by-name/op/openiscsi/package.nix
index 9bb98fbeea3b..d1074588b97f 100644
--- a/pkgs/by-name/op/openiscsi/package.nix
+++ b/pkgs/by-name/op/openiscsi/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     kmod
-    (lib.getLib open-isns)
+    open-isns
     openssl
     systemd
     util-linux
