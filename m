From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] thonny: nixfmt-rfc-style
Date: Sun, 15 Sep 2024 07:01:12 +0000
Message-ID: <341989.patch.b28301d78466@nixpkgs.nixlore.dev>
In-Reply-To: <341989@nixpkgs.nixlore.dev>
References: <341989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341989/commits/b28301d784662f8974d1203bdf933c04f84ab098
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thonny/package.nix | 65 +++++++++++++++++++-----------
 1 file changed, 41 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/th/thonny/package.nix b/pkgs/by-name/th/thonny/package.nix
index 0ff468dcd38a..a3448dacf3ef 100644
--- a/pkgs/by-name/th/thonny/package.nix
+++ b/pkgs/by-name/th/thonny/package.nix
@@ -1,4 +1,12 @@
-{ lib, stdenv, fetchFromGitHub, python3, makeDesktopItem, copyDesktopItems, desktopToDarwinBundle }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python3,
+  makeDesktopItem,
+  copyDesktopItems,
+  desktopToDarwinBundle,
+}:
 
 with python3.pkgs;
 
@@ -13,31 +21,40 @@ buildPythonApplication rec {
     hash = "sha256-/ms2RESnV3bsJpK1zYYLHNUu1FtA6PntaseTbKMfUMc=";
   };
 
-  nativeBuildInputs = [ copyDesktopItems ]
-    ++ lib.optional stdenv.isDarwin desktopToDarwinBundle;
+  nativeBuildInputs = [ copyDesktopItems ] ++ lib.optional stdenv.isDarwin desktopToDarwinBundle;
 
-  desktopItems = [ (makeDesktopItem {
-    name = "Thonny";
-    exec = "thonny";
-    icon = "thonny";
-    desktopName = "Thonny";
-    comment     = "Python IDE for beginners";
-    categories  = [ "Development" "IDE" ];
-  }) ];
+  desktopItems = [
+    (makeDesktopItem {
+      name = "Thonny";
+      exec = "thonny";
+      icon = "thonny";
+      desktopName = "Thonny";
+      comment = "Python IDE for beginners";
+      categories = [
+        "Development"
+        "IDE"
+      ];
+    })
+  ];
 
-  propagatedBuildInputs = with python3.pkgs; ([
-    jedi
-    pyserial
-    tkinter
-    docutils
-    pylint
-    mypy
-    pyperclip
-    asttokens
-    send2trash
-  ] ++ lib.optionals stdenv.isLinux [
-    dbus-next
-  ]);
+  propagatedBuildInputs =
+    with python3.pkgs;
+    (
+      [
+        jedi
+        pyserial
+        tkinter
+        docutils
+        pylint
+        mypy
+        pyperclip
+        asttokens
+        send2trash
+      ]
+      ++ lib.optionals stdenv.isLinux [
+        dbus-next
+      ]
+    );
 
   preInstall = ''
     export HOME=$(mktemp -d)
