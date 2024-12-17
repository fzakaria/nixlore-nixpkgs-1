From: "pcboy" <david.hagege@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harlequin: Downgrade textual to 0.82 temporarily
Date: Tue, 17 Dec 2024 02:44:23 +0000
Message-ID: <365766.patch.5c1325e3d550@nixpkgs.nixlore.dev>
In-Reply-To: <365766@nixpkgs.nixlore.dev>
References: <365766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365766/commits/5c1325e3d550afcbb22a8b42700b761eab64d2c6
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/harlequin/package.nix | 41 +++++++++++++++++++++++----
 1 file changed, 35 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index 4f9afa90bd28..0d517b1257ea 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -2,14 +2,31 @@
   lib,
   python3Packages,
   fetchFromGitHub,
-  harlequin,
-  testers,
   nix-update-script,
   versionCheckHook,
   glibcLocales,
   withPostgresAdapter ? true,
   withBigQueryAdapter ? true,
 }:
+let
+  # Temporarily use textual 0.82 until harlequin is updated for 0.86
+  # https://github.com/NixOS/nixpkgs/issues/364867
+  textual_0_82 = (
+    python3Packages.textual.overrideAttrs (old: rec {
+      version = "0.82.0";
+
+      src = fetchFromGitHub {
+        owner = "Textualize";
+        repo = "textual";
+        rev = "refs/tags/v${version}";
+        hash = "sha256-belpoXQ+CkTchK+FjI/Ur8v4cNgzX39xLdNfPCwaU6E=";
+      };
+      disabledTests = old.disabledTests ++ [
+        "test_selection"
+      ];
+    })
+  );
+in
 python3Packages.buildPythonApplication rec {
   pname = "harlequin";
   version = "1.25.2";
@@ -22,7 +39,10 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-ov9pMvFzJAMfOM7JeSgnp6dZ424GiRaH7W5OCKin9Jk=";
   };
 
-  pythonRelaxDeps = [ "textual" ];
+  pythonRelaxDeps = [
+    "textual"
+    "numpy"
+  ];
 
   build-system = with python3Packages; [ poetry-core ];
 
@@ -40,9 +60,18 @@ python3Packages.buildPythonApplication rec {
       questionary
       rich-click
       sqlfmt
-      textual
-      textual-fastdatatable
-      textual-textarea
+      textual_0_82
+      (textual-fastdatatable.override {
+        textual = textual_0_82;
+      })
+      (
+        (textual-textarea.override {
+          textual = textual_0_82;
+        }).overrideAttrs
+        (_: {
+          disabledTestPaths = [ "tests/functional_tests" ];
+        })
+      )
       tomlkit
     ]
     ++ lib.optionals withPostgresAdapter [ harlequin-postgres ]
