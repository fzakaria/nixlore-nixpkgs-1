From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] printrun: migrate to pythonRelaxDepsHook
Date: Fri, 21 Feb 2025 17:05:01 +0000
Message-ID: <383991.patch.5ca79898deaa@nixpkgs.nixlore.dev>
In-Reply-To: <383991@nixpkgs.nixlore.dev>
References: <383991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383991/commits/5ca79898deaa1c2db89714d3c904d3d12be04dba
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/printrun/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/printrun/package.nix b/pkgs/by-name/pr/printrun/package.nix
index 088dc789b092..57aad66a6c23 100644
--- a/pkgs/by-name/pr/printrun/package.nix
+++ b/pkgs/by-name/pr/printrun/package.nix
@@ -18,12 +18,14 @@ python3Packages.buildPythonApplication rec {
   };
 
   postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace "pyglet >= 1.1, < 2.0" "pyglet" \
-      --replace "cairosvg >= 1.0.9, < 2.6.0" "cairosvg"
     sed -i -r "s|/usr(/local)?/share/|$out/share/|g" printrun/utils.py
   '';
 
+  pythonRelaxDeps = [
+    "pyglet"
+    "cairosvg"
+  ];
+
   nativeBuildInputs = [
     glib
     wrapGAppsHook3
