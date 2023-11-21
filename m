From: "pokon548" <65808665+pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flowtime: 3.1 -> 6.1
Date: Tue, 21 Nov 2023 07:36:37 +0000
Message-ID: <268890.patch.161b691b11d6@nixpkgs.nixlore.dev>
In-Reply-To: <268890@nixpkgs.nixlore.dev>
References: <268890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268890/commits/161b691b11d66886b3b12e82e13d42d7e4d032e7
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/flowtime/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/flowtime/default.nix b/pkgs/applications/misc/flowtime/default.nix
index 17d6923f84cf..6ede1b080f25 100644
--- a/pkgs/applications/misc/flowtime/default.nix
+++ b/pkgs/applications/misc/flowtime/default.nix
@@ -13,20 +13,23 @@
 , desktop-file-utils
 , glib
 , pkg-config
+, libportal-gtk4
+, blueprint-compiler
 }:
 
 stdenv.mkDerivation rec {
   pname = "flowtime";
-  version = "3.1";
+  version = "6.1";
 
   src = fetchFromGitHub {
     owner = "Diego-Ivan";
     repo = "Flowtime";
     rev = "v${version}";
-    hash = "sha256-aXGdHFj9P8+33VuR8YBi+YYN/vBn94drmtKzNDc4SAY=";
+    hash = "sha256-wTqHTkt1O3Da2fzxf6DiQjrqOt65ZEhLOkGK5C6HzIk=";
   };
 
   nativeBuildInputs = [
+    blueprint-compiler
     desktop-file-utils
     glib
     gobject-introspection
@@ -41,6 +44,7 @@ stdenv.mkDerivation rec {
     libadwaita
     libxml2
     libgee
+    libportal-gtk4
   ] ++ (with gst_all_1; [
     gstreamer
     gst-plugins-base
@@ -51,6 +55,6 @@ stdenv.mkDerivation rec {
     description = "Get what motivates you done, without losing concentration";
     homepage = "https://github.com/Diego-Ivan/Flowtime";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ foo-dogsquared ];
+    maintainers = with maintainers; [ foo-dogsquared pokon548 ];
   };
 }
