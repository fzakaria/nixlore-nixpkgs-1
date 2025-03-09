From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimb: 3.6.0 -> 3.7.0
Date: Sun, 09 Mar 2025 21:51:01 +0000
Message-ID: <388540.patch.2a0f98e0f80a@nixpkgs.nixlore.dev>
In-Reply-To: <388540@nixpkgs.nixlore.dev>
References: <388540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388540/commits/2a0f98e0f80a1f3a514ffce13883203b0fdc20cf
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vimb-unwrapped/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/vi/vimb-unwrapped/package.nix b/pkgs/by-name/vi/vimb-unwrapped/package.nix
index 6e3b56ef58ba..269e78b8c05b 100644
--- a/pkgs/by-name/vi/vimb-unwrapped/package.nix
+++ b/pkgs/by-name/vi/vimb-unwrapped/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   libsoup_2_4,
-  webkitgtk_4_0,
+  webkitgtk_4_1,
   gtk3,
   glib-networking,
   gsettings-desktop-schemas,
@@ -13,23 +13,24 @@
 
 stdenv.mkDerivation rec {
   pname = "vimb";
-  version = "3.6.0";
+  version = "3.7.0";
 
   src = fetchFromGitHub {
     owner = "fanglingsu";
     repo = "vimb";
-    rev = version;
-    sha256 = "sha256-Eq4riJSznKpkW9JJDnTCLxZ9oMJTmWkIoGphOiCcSAg=";
+    tag = version;
+    hash = "sha256-NW9B/hybSOaojKIubaxiQ+Nd5f/D4XKxPl9vUyFoX/k=";
   };
 
   nativeBuildInputs = [
     wrapGAppsHook3
     pkg-config
   ];
+
   buildInputs = [
     gtk3
     libsoup_2_4
-    webkitgtk_4_0
+    webkitgtk_4_1
     glib-networking
     gsettings-desktop-schemas
   ];
@@ -53,6 +54,6 @@ stdenv.mkDerivation rec {
     homepage = "https://fanglingsu.github.io/vimb/";
     license = lib.licenses.gpl3;
     maintainers = [ ];
-    platforms = with lib.platforms; linux;
+    platforms = lib.platforms.linux;
   };
 }
