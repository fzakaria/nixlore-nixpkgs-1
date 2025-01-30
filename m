From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] menulibre: use `writableTmpDirAsHomeHook`
Date: Thu, 30 Jan 2025 19:56:54 +0000
Message-ID: <378110.patch.e3d1fe03ed00@nixpkgs.nixlore.dev>
In-Reply-To: <378110@nixpkgs.nixlore.dev>
References: <378110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378110/commits/e3d1fe03ed006725039cdddb2ca9a222e837f3aa
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/menulibre/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/me/menulibre/package.nix b/pkgs/by-name/me/menulibre/package.nix
index 530d0f8f7ab6..a5a9e2e8bb87 100644
--- a/pkgs/by-name/me/menulibre/package.nix
+++ b/pkgs/by-name/me/menulibre/package.nix
@@ -10,6 +10,7 @@
   nix-update-script,
   testers,
   menulibre,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -19,7 +20,7 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "bluesabre";
     repo = "menulibre";
-    rev = "menulibre-${version}";
+    tag = "menulibre-${version}";
     hash = "sha256-IfsuOYP/H3r1GDWMVVSBfYvQS+01VJaAlZu+c05geWg=";
   };
 
@@ -35,6 +36,7 @@ python3Packages.buildPythonApplication rec {
     intltool
     gobject-introspection
     wrapGAppsHook3
+    writableTmpDirAsHomeHook
   ];
 
   postPatch = ''
@@ -43,10 +45,6 @@ python3Packages.buildPythonApplication rec {
       --replace-fail 'update_desktop_file(desktop_file, script_path)' ""
   '';
 
-  preBuild = ''
-    export HOME=$TMPDIR
-  '';
-
   passthru = {
     updateScript = nix-update-script { };
     tests.version = testers.testVersion {
