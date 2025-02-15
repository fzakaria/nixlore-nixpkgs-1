From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] easyroam-connect-desktop: 1.3.5 -> 1.4.3
Date: Sat, 15 Feb 2025 01:35:49 +0000
Message-ID: <382189.patch.a8da90c38eef@nixpkgs.nixlore.dev>
In-Reply-To: <382189@nixpkgs.nixlore.dev>
References: <382189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382189/commits/a8da90c38eef8207deb0ec87e76892f6b4b58977
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ea/easyroam-connect-desktop/package.nix      | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ea/easyroam-connect-desktop/package.nix b/pkgs/by-name/ea/easyroam-connect-desktop/package.nix
index 5053779b9c09..8a7edb592fbb 100644
--- a/pkgs/by-name/ea/easyroam-connect-desktop/package.nix
+++ b/pkgs/by-name/ea/easyroam-connect-desktop/package.nix
@@ -14,14 +14,15 @@
   webkitgtk_4_1,
   glib-networking,
   wrapGAppsHook3,
+  dpkg,
 }:
 stdenv.mkDerivation rec {
   pname = "easyroam-connect-desktop";
-  version = "1.3.5";
+  version = "1.4.3";
 
   src = fetchurl {
-    url = "http://packages.easyroam.de/repos/easyroam-desktop/pool/main/e/easyroam-desktop/easyroam_connect_desktop-${version}+${version}-linux.deb";
-    hash = "sha256-TRzEPPjsD1+eSuElvbTV4HJFfwfS+EH+r/OhdMP8KG0=";
+    url = "https://packages.easyroam.de/repos/easyroam-desktop/pool/main/e/easyroam-desktop/easyroam_connect_desktop-${version}+${version}-linux.deb";
+    hash = "sha256-03PLAUQQWlaAO+0cYcCorc1Q6wAhvLQGXNu0mqh8Lvw=";
   };
 
   dontConfigure = true;
@@ -30,6 +31,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     autoPatchelfHook
     wrapGAppsHook3
+    dpkg
   ];
 
   buildInputs = [
@@ -45,17 +47,11 @@ stdenv.mkDerivation rec {
     glib-networking
   ];
 
-  unpackPhase = ''
-    ar p $src data.tar.xz | tar xJ
-  '';
-
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out
-    cp -r usr/share $out/share
-
     mkdir -p $out/bin
+    cp -r usr/share $out/share
     ln -s $out/share/easyroam_connect_desktop/easyroam_connect_desktop $out/bin/easyroam_connect_desktop
 
     runHook postInstall
