From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qutebrowser: 3.2.1 -> 3.3.1
Date: Sun, 13 Oct 2024 01:36:53 +0000
Message-ID: <348179.patch.44d4e4f60a5f@nixpkgs.nixlore.dev>
In-Reply-To: <348179@nixpkgs.nixlore.dev>
References: <348179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348179/commits/44d4e4f60a5f03c0e1b220692b7bcb01dcf7bed4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/qutebrowser/qutebrowser/compare/v3.2.1...v3.3.1

Changelog: https://github.com/qutebrowser/qutebrowser/blob/v3.3.1/doc/changelog.asciidoc
---
 .../networking/browsers/qutebrowser/default.nix        | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
index 64fee95385cc..0586d6cc5fc9 100644
--- a/pkgs/applications/networking/browsers/qutebrowser/default.nix
+++ b/pkgs/applications/networking/browsers/qutebrowser/default.nix
@@ -26,15 +26,17 @@ let
     stripRoot = false;
   };
 
-  version = "3.2.1";
+  version = "3.3.1";
 in
 
 python3.pkgs.buildPythonApplication {
   pname = "qutebrowser" + lib.optionalString (!isQt6) "-qt5";
   inherit version;
+  pyproject = true;
+
   src = fetchurl {
     url = "https://github.com/qutebrowser/qutebrowser/releases/download/v${version}/qutebrowser-${version}.tar.gz";
-    hash = "sha256-AqevKmxds42HsiWwuEEsgNmDgzXzLQ6KOPbX+804iX0=";
+    hash = "sha256-qttkrMxzC8mhXONByaBYCx82OD7Uh09U0xzh2r6U4Xo=";
   };
 
   # Needs tox
@@ -47,6 +49,10 @@ python3.pkgs.buildPythonApplication {
     qtwayland
   ];
 
+  build-system = with python3.pkgs; [
+    setuptools
+  ];
+
   nativeBuildInputs = [
     wrapQtAppsHook asciidoc
     docbook_xml_dtd_45 docbook_xsl libxml2 libxslt
