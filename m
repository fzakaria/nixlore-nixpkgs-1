From: "Julian Stecklina" <js@alien8.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] eois-installer: use systemdLibs instead of systemdMinimal
Date: Sun, 29 Oct 2023 12:15:27 +0000
Message-ID: <264163.patch.14b52272ae19@nixpkgs.nixlore.dev>
In-Reply-To: <264163@nixpkgs.nixlore.dev>
References: <264163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264163/commits/14b52272ae1988a223c8283a063c18ead4c85ef2
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/eos-installer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/eos-installer/default.nix b/pkgs/applications/misc/eos-installer/default.nix
index 67e6b2bc97ad..267546c42f85 100644
--- a/pkgs/applications/misc/eos-installer/default.nix
+++ b/pkgs/applications/misc/eos-installer/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchFromGitHub, writeText
 , glib, meson, ninja, pkg-config, python3
-, coreutils, gnome-desktop, gnupg, gtk3, systemdMinimal, udisks
+, coreutils, gnome-desktop, gnupg, gtk3, systemdLibs, udisks
 }:
 
 stdenv.mkDerivation rec {
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     glib gnupg meson ninja pkg-config python3
   ];
-  buildInputs = [ gnome-desktop gtk3 systemdMinimal udisks ];
+  buildInputs = [ gnome-desktop gtk3 systemdLibs udisks ];
 
   preConfigure = ''
     patchShebangs tests
