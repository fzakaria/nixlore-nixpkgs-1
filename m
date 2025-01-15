From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] alpaca: 3.2.0 -> 3.5.0
Date: Wed, 15 Jan 2025 22:12:18 +0000
Message-ID: <374152.patch.501e3f0dec99@nixpkgs.nixlore.dev>
In-Reply-To: <374152@nixpkgs.nixlore.dev>
References: <374152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374152/commits/501e3f0dec99ea54c3e2c2e0a8b3041e9c0ca830
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alpaca/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alpaca/package.nix b/pkgs/by-name/al/alpaca/package.nix
index 83065ff554ed..4b914396aa59 100644
--- a/pkgs/by-name/al/alpaca/package.nix
+++ b/pkgs/by-name/al/alpaca/package.nix
@@ -14,18 +14,19 @@
   xdg-utils,
   ollama,
   vte-gtk4,
+  libspelling,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "alpaca";
-  version = "3.2.0";
+  version = "3.5.0";
   pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "Jeffser";
     repo = "Alpaca";
     tag = version;
-    hash = "sha256-Mh+LYslVmb4l+ZCB1Si7hxugzHPz/mULUMBNeJI12r0=";
+    hash = "sha256-YheyeT9KiH9LphFfExie7RU7q/qVni5pFdpz32rM8RQ=";
   };
 
   nativeBuildInputs = [
@@ -42,6 +43,7 @@ python3Packages.buildPythonApplication rec {
     libadwaita
     gtksourceview5
     vte-gtk4
+    libspelling
   ];
 
   dependencies = with python3Packages; [
@@ -54,6 +56,7 @@ python3Packages.buildPythonApplication rec {
     pydbus
     odfpy
     pyicu
+    matplotlib
   ];
 
   dontWrapGApps = true;
