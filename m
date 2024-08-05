From: "flokl" <flokl.2437@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockbarx: 1.0-beta2 -> 1.0-beta4
Date: Mon, 05 Aug 2024 17:45:31 +0000
Message-ID: <332529.patch.9df63d3f612c@nixpkgs.nixlore.dev>
In-Reply-To: <332529@nixpkgs.nixlore.dev>
References: <332529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332529/commits/9df63d3f612caaf06cccad0ca1d1b9a3f6f2855e
X-GitHub-Login: flokl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/dockbarx/default.nix | 21 ++-------------------
 1 file changed, 2 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/misc/dockbarx/default.nix b/pkgs/applications/misc/dockbarx/default.nix
index 815a482a216f..a3cccb9f859f 100644
--- a/pkgs/applications/misc/dockbarx/default.nix
+++ b/pkgs/applications/misc/dockbarx/default.nix
@@ -11,13 +11,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "dockbarx";
-  version = "1.0-beta2";
+  version = "1.0-beta4";
 
   src = fetchFromGitHub {
     owner = "xuzhen";
     repo = "dockbarx";
     rev = version;
-    sha256 = "sha256-WMRTtprDHUbOOYVHshx7WpBlYshbiDjI12Rw3tQQuPI=";
+    sha256 = "sha256-J/5KpHptGzgRF1qIGrgjkRR3in5pE0ffkiYVTR3iZKY=";
   };
 
   nativeBuildInputs = [
@@ -46,23 +46,6 @@ python3Packages.buildPythonApplication rec {
 
   dontWrapGApps = true;
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace /usr/ "" \
-      --replace '"/", "usr", "share",' '"share",'
-
-    for f in \
-      dbx_preference \
-      dockbarx/applets.py \
-      dockbarx/dockbar.py \
-      dockbarx/iconfactory.py \
-      dockbarx/theme.py \
-      mate_panel_applet/dockbarx_mate_applet
-    do
-      substituteInPlace $f --replace /usr/share/ $out/share/
-    done
-  '';
-
   postInstall = ''
     glib-compile-schemas $out/share/glib-2.0/schemas
   '';
