From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ayatana-ido: fix cross compilation
Date: Sun, 01 Sep 2024 12:15:50 +0000
Message-ID: <338790.patch.e272eb2fd75c@nixpkgs.nixlore.dev>
In-Reply-To: <338790@nixpkgs.nixlore.dev>
References: <338790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338790/commits/e272eb2fd75c38299905032fb1d3086021f7bd47
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ay/ayatana-ido/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ay/ayatana-ido/package.nix b/pkgs/by-name/ay/ayatana-ido/package.nix
index bef38a42a476..ae8f9419fb89 100644
--- a/pkgs/by-name/ay/ayatana-ido/package.nix
+++ b/pkgs/by-name/ay/ayatana-ido/package.nix
@@ -1,6 +1,7 @@
 {
   cmake,
   fetchFromGitHub,
+  glib,
   gtk3,
   lib,
   pkg-config,
@@ -20,11 +21,14 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
+    glib # for glib-mkenums
     pkg-config
   ];
 
   buildInputs = [ gtk3 ];
 
+  strictDeps = true;
+
   meta = with lib; {
     description = "Ayatana Display Indicator Objects";
     homepage = "https://github.com/AyatanaIndicators/ayatana-ido";
