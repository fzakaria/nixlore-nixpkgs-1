From: "traxys" <quentin+dev@familleboyer.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fit-trackee: 0.7.31 -> 0.8.5
Date: Sun, 21 Jul 2024 16:09:27 +0000
Message-ID: <328942.patch.8daf94c1f514@nixpkgs.nixlore.dev>
In-Reply-To: <328942@nixpkgs.nixlore.dev>
References: <328942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328942/commits/8daf94c1f51499f1fa8af132c37ce5f98c7a5f87
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This upgrade will require database migration updates

Diff: https://github.com/SamR1/FitTrackee/compare/v0.7.31...v0.8.5

Changelog: https://github.com/SamR1/FitTrackee/blob/v0.8.5/CHANGELOG.md
---
 .../geospatial/fit-trackee/default.nix        | 25 +++++++++----------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/servers/geospatial/fit-trackee/default.nix b/pkgs/servers/geospatial/fit-trackee/default.nix
index b2f784649599..587fb24c2087 100644
--- a/pkgs/servers/geospatial/fit-trackee/default.nix
+++ b/pkgs/servers/geospatial/fit-trackee/default.nix
@@ -25,29 +25,27 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "fit-trackee";
-  version = "0.7.31";
-  format = "pyproject";
+  version = "0.8.5";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SamR1";
     repo = "FitTrackee";
-    rev = "v${version}";
-    hash = "sha256-qKUdpuxslhS6k9EiWvbU/0hSXH1y9mjhXs02pugTF3g=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-BY4bBz9yBgAJ28iriqweAWm7Df5jh/W7bNlInmjMU5Q=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail psycopg2-binary psycopg2 \
-      --replace-fail 'flask = "^3.0.2"' 'flask = "*"' \
-      --replace-fail 'pyopenssl = "^24.0.0"' 'pyopenssl = "*"' \
-      --replace-fail 'sqlalchemy = "=1.4.51"' 'sqlalchemy = "*"'
+      --replace-fail 'gunicorn = "^22.0.0"' 'gunicorn = "*"' \
+      --replace-fail psycopg2-binary psycopg2
   '';
 
-  nativeBuildInputs = [
+  build-system = [
     python3.pkgs.poetry-core
   ];
 
-  propagatedBuildInputs = with python.pkgs; [
+  dependencies = with python.pkgs; [
     authlib
     babel
     dramatiq
@@ -95,11 +93,12 @@ python.pkgs.buildPythonApplication rec {
     export TMP=$(mktemp -d)
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Self-hosted outdoor activity tracker :bicyclist";
     homepage = "https://github.com/SamR1/FitTrackee";
     changelog = "https://github.com/SamR1/FitTrackee/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [ traxys ];
+    license = lib.licenses.agpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ traxys ];
   };
 }
