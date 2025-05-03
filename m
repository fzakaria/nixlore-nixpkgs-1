From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krop: 0.6.0 -> 0.7.0
Date: Sat, 03 May 2025 00:55:56 +0000
Message-ID: <403790.patch.2d13c1de801f@nixpkgs.nixlore.dev>
In-Reply-To: <403790@nixpkgs.nixlore.dev>
References: <403790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403790/commits/2d13c1de801fa83e90fea196ecd86189cee86b1b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/arminstraub/krop/compare/v0.6.0...v0.7.0
---
 pkgs/by-name/kr/krop/package.nix | 50 +++++++++-----------------------
 1 file changed, 13 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/kr/krop/package.nix b/pkgs/by-name/kr/krop/package.nix
index 889cd4317e04..6fece014dffa 100644
--- a/pkgs/by-name/kr/krop/package.nix
+++ b/pkgs/by-name/kr/krop/package.nix
@@ -1,62 +1,38 @@
 {
   lib,
+  python3Packages,
   fetchFromGitHub,
-  python3,
   libsForQt5,
   ghostscript,
-  qt5,
-  fetchPypi,
 }:
 
-let
-  py = python3.override {
-    self = py;
-    packageOverrides = self: super: {
-      # Can be removed once this is merged
-      # https://github.com/arminstraub/krop/pull/40
-      pypdf2 = super.pypdf2.overridePythonAttrs (oldAttrs: rec {
-        version = "2.12.1";
-        src = fetchPypi {
-          pname = "PyPDF2";
-          inherit version;
-          hash = "sha256-4D7xirzHXadBoKzBp3SSU0loh744zZiHvM4c7jk9pF4=";
-        };
-      });
-    };
-  };
-in
-
-py.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "krop";
-  version = "0.6.0";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "arminstraub";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "1ygzc7vlwszqmsd3v1dsqp1dpsn6inx7g8gck63alvf88dbn8m3s";
+    repo = "krop";
+    tag = "v${version}";
+    hash = "sha256-8mhTUP0oS+AnZXVmywxBTbR1OOg18U0RQ1H9lyjaiVI=";
   };
 
-  propagatedBuildInputs = with py.pkgs; [
-    pyqt5
-    pypdf2
-    poppler-qt5
-    ghostscript
-  ];
+  nativeBuildInputs = [ libsForQt5.wrapQtAppsHook ];
 
   buildInputs = [
     libsForQt5.poppler
     libsForQt5.qtwayland
   ];
 
-  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
+  dependencies = with python3Packages; [
+    pyqt5
+    pypdf2
+    poppler-qt5
+    ghostscript
+  ];
 
   makeWrapperArgs = [ "\${qtWrapperArgs[@]}" ];
 
-  postInstall = ''
-    install -m666 -Dt $out/share/applications krop.desktop
-  '';
-
   # Disable checks because of interference with older Qt versions // xcb
   doCheck = false;
 
