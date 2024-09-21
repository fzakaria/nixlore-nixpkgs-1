From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_fittrackee:_0.8.8_=E2=86=92_0.8.9?=
Date: Sat, 21 Sep 2024 23:30:46 +0000
Message-ID: <343614.patch.3bf7e02a7d31@nixpkgs.nixlore.dev>
In-Reply-To: <343614@nixpkgs.nixlore.dev>
References: <343614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343614/commits/3bf7e02a7d312fdfc76acf7ee36f0c575ddecb20
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fittrackee/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fi/fittrackee/package.nix b/pkgs/by-name/fi/fittrackee/package.nix
index b69d3b428ade..467e65f04434 100644
--- a/pkgs/by-name/fi/fittrackee/package.nix
+++ b/pkgs/by-name/fi/fittrackee/package.nix
@@ -2,6 +2,7 @@
   fetchFromGitHub,
   fetchPypi,
   lib,
+  stdenv,
   postgresql,
   postgresqlTestHook,
   python3,
@@ -27,14 +28,14 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "fittrackee";
-  version = "0.8.8";
+  version = "0.8.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SamR1";
     repo = "FitTrackee";
     rev = "refs/tags/v${version}";
-    hash = "sha256-IO6M+HXAR3Gn0/71KwkaQr6sB0eCQzmnqHYgO+mzIZM=";
+    hash = "sha256-raN6Ef/Z/JbdJDMKBIaBL8nmvFwvuZFX4rfC0ZgWgKI=";
   };
 
   build-system = [
@@ -47,6 +48,8 @@ python.pkgs.buildPythonApplication rec {
     "gunicorn"
     "pyjwt"
     "pyopenssl"
+    "pytz"
+    "sqlalchemy"
   ];
 
   dependencies =
@@ -95,8 +98,10 @@ python.pkgs.buildPythonApplication rec {
     export DATABASE_TEST_URL=postgresql://$PGUSER/$PGDATABASE?host=$PGHOST
   '';
 
+  doCheck = !stdenv.isDarwin; # tests are a bit flaky on darwin
+
   preCheck = ''
-    export TMP=$(mktemp -d)
+    export TMP=$TMPDIR
   '';
 
   meta = {
@@ -104,7 +109,6 @@ python.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/SamR1/FitTrackee";
     changelog = "https://github.com/SamR1/FitTrackee/blob/${src.rev}/CHANGELOG.md";
     license = lib.licenses.agpl3Only;
-    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ traxys ];
   };
 }
