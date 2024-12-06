From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] satellite: 0.5.0 -> 0.9.0
Date: Fri, 06 Dec 2024 14:03:44 +0000
Message-ID: <362423.patch.882ff1b923f7@nixpkgs.nixlore.dev>
In-Reply-To: <362423@nixpkgs.nixlore.dev>
References: <362423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362423/commits/882ff1b923f74821589dd571d6a9e9b955f42fc6
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/satellite/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sa/satellite/package.nix b/pkgs/by-name/sa/satellite/package.nix
index 959204a338e3..6411512c8a69 100644
--- a/pkgs/by-name/sa/satellite/package.nix
+++ b/pkgs/by-name/sa/satellite/package.nix
@@ -3,15 +3,14 @@
   python3,
   fetchFromGitea,
   gobject-introspection,
-  gtk3,
-  libhandy,
+  libadwaita,
   modemmanager,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "satellite";
-  version = "0.5.0";
+  version = "0.9.0";
 
   pyproject = true;
 
@@ -20,19 +19,18 @@ python3.pkgs.buildPythonApplication rec {
     owner = "tpikonen";
     repo = "satellite";
     tag = version;
-    hash = "sha256-61HCk0W07w0LybSVB4APvQX4PMSsqH9mKGzc+Rmno90=";
+    hash = "sha256-w0ZpH1joFoV7W7PH74//LGLUJQLCpAGcC6GlyTbdsTE=";
   };
 
   nativeBuildInputs = [
     gobject-introspection
-    wrapGAppsHook3
+    wrapGAppsHook4
   ];
 
   build-system = with python3.pkgs; [ setuptools ];
 
   buildInputs = [
-    gtk3
-    libhandy
+    libadwaita
     modemmanager
   ];
 
