From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.ezdxf: enable more tests
Date: Fri, 28 Mar 2025 07:56:56 +0000
Message-ID: <393920.patch.fd10c63ae306@nixpkgs.nixlore.dev>
In-Reply-To: <393920@nixpkgs.nixlore.dev>
References: <393920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393920/commits/fd10c63ae3062ca350748a7519bc41fcad56cfad
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ezdxf/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/ezdxf/default.nix b/pkgs/development/python-modules/ezdxf/default.nix
index 91a1d77caa89..80c9c467927c 100644
--- a/pkgs/development/python-modules/ezdxf/default.nix
+++ b/pkgs/development/python-modules/ezdxf/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   pyparsing,
@@ -14,6 +15,7 @@
   matplotlib,
   pymupdf,
   pyqt5,
+  librecad,
 }:
 
 buildPythonPackage rec {
@@ -65,6 +67,15 @@ buildPythonPackage rec {
     "ezdxf.addons"
   ];
 
+  preCheck = ''
+    ln -s "${librecad}/${
+      if stdenv.hostPlatform.isDarwin then
+        "Applications/LibreCAD.app/Contents/Resources"
+      else
+        "share/librecad"
+    }/fonts" fonts/librecad
+  '';
+
   meta = {
     description = "Python package to read and write DXF drawings (interface to the DXF file format)";
     mainProgram = "ezdxf";
