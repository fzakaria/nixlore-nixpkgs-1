From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.ezdxf: add withGui argument
Date: Fri, 28 Mar 2025 07:56:57 +0000
Message-ID: <393920.patch.3cd97b94fa81@nixpkgs.nixlore.dev>
In-Reply-To: <393920@nixpkgs.nixlore.dev>
References: <393920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393920/commits/3cd97b94fa81b848a4b375c38d9663ee3b6fd5be
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ezdxf/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ezdxf/default.nix b/pkgs/development/python-modules/ezdxf/default.nix
index 80c9c467927c..fd6cd988cd00 100644
--- a/pkgs/development/python-modules/ezdxf/default.nix
+++ b/pkgs/development/python-modules/ezdxf/default.nix
@@ -15,6 +15,8 @@
   matplotlib,
   pymupdf,
   pyqt5,
+  withGui ? false,
+  qt6,
   librecad,
 }:
 
@@ -31,12 +33,15 @@ buildPythonPackage rec {
     hash = "sha256-p8wvnBIOOcZ8XKPN1b9wsWF9eutSNeeoGSkgLfA/kjQ=";
   };
 
+  nativeBuildInputs = lib.optionals withGui [ qt6.wrapQtAppsHook ];
+
   dependencies = [
     pyparsing
     typing-extensions
     numpy
     fonttools
-  ];
+  ]
+  ++ lib.optionals withGui ([ qt6.qtbase ] ++ optional-dependencies.draw);
 
   optional-dependencies = {
     draw = [
@@ -58,6 +63,12 @@ buildPythonPackage rec {
     cython
   ];
 
+  dontWrapQtApps = true;
+
+  preFixup = lib.optionalString withGui ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
   checkInputs = [ pillow ];
 
   nativeCheckInputs = [ pytestCheckHook ];
