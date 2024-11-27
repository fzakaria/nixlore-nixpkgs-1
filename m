From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] toot: 0.42.0 -> 0.45.0
Date: Wed, 27 Nov 2024 10:49:29 +0000
Message-ID: <359547.patch.db25d37ac6ca@nixpkgs.nixlore.dev>
In-Reply-To: <359547@nixpkgs.nixlore.dev>
References: <359547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359547/commits/db25d37ac6ca7f935fb50b0ed7e85a24de952d4a
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ihabunek/toot/compare/0.42.0...0.45.0
Changelog:
https://github.com/ihabunek/toot/releases/tag/0.45.0
https://github.com/ihabunek/toot/releases/tag/0.44.1
https://github.com/ihabunek/toot/releases/tag/0.44.0
https://github.com/ihabunek/toot/releases/tag/0.43.0
(cherry picked from commit 2d3e8a86f857fc0d39fdb0a3b2612cc6b29d7677)
Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/applications/misc/toot/default.nix | 49 ++++++++++++++++++-------
 1 file changed, 35 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/misc/toot/default.nix b/pkgs/applications/misc/toot/default.nix
index 496644ff4d42..0f1b5ce9ed1b 100644
--- a/pkgs/applications/misc/toot/default.nix
+++ b/pkgs/applications/misc/toot/default.nix
@@ -1,36 +1,57 @@
-{ lib, fetchFromGitHub, python3Packages, nixosTests }:
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  nixosTests,
+}:
 
 python3Packages.buildPythonApplication rec {
   pname = "toot";
-  version = "0.42.0";
+  version = "0.45.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
-    owner  = "ihabunek";
-    repo   = "toot";
+    owner = "ihabunek";
+    repo = "toot";
     rev = "refs/tags/${version}";
-    sha256 = "sha256-FxA/loJzb/DBI1vWC71IFqdFcwjwIezhBJCGNeBzRoU=";
+    hash = "sha256-xBpqB81LSOq+eGVwEL6fAxBR8UXCduf5syzCdwydW4Q=";
   };
 
   nativeCheckInputs = with python3Packages; [ pytest ];
 
-  propagatedBuildInputs = with python3Packages;
-  [
-    requests beautifulsoup4 future wcwidth
-    urwid urwidgets psycopg2 tomlkit click
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = with python3Packages; [
+    requests
+    beautifulsoup4
+    wcwidth
+    urwid
+    urwidgets
+    tomlkit
+    click
+    pillow
+    term-image
   ];
 
   checkPhase = ''
+    runHook preCheck
     py.test
+    runHook postCheck
   '';
 
   passthru.tests.toot = nixosTests.pleroma;
 
-  meta = with lib; {
+  meta = {
     description = "Mastodon CLI interface";
     mainProgram = "toot";
-    homepage    = "https://github.com/ihabunek/toot";
-    license     = licenses.gpl3;
-    maintainers = [ maintainers.matthiasbeyer ];
+    homepage = "https://github.com/ihabunek/toot";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      matthiasbeyer
+      aleksana
+    ];
   };
-
 }
