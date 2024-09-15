From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] thonny: add darwin bundle
Date: Sun, 15 Sep 2024 07:01:10 +0000
Message-ID: <341989.patch.61fd4d4a3d1d@nixpkgs.nixlore.dev>
In-Reply-To: <341989@nixpkgs.nixlore.dev>
References: <341989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341989/commits/61fd4d4a3d1d520a5d02d6e7a01d6c358ba21570
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/thonny/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/thonny/default.nix b/pkgs/applications/editors/thonny/default.nix
index d051d2818e23..0ff468dcd38a 100644
--- a/pkgs/applications/editors/thonny/default.nix
+++ b/pkgs/applications/editors/thonny/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, python3, makeDesktopItem, copyDesktopItems }:
+{ lib, stdenv, fetchFromGitHub, python3, makeDesktopItem, copyDesktopItems, desktopToDarwinBundle }:
 
 with python3.pkgs;
 
@@ -13,7 +13,8 @@ buildPythonApplication rec {
     hash = "sha256-/ms2RESnV3bsJpK1zYYLHNUu1FtA6PntaseTbKMfUMc=";
   };
 
-  nativeBuildInputs = [ copyDesktopItems ];
+  nativeBuildInputs = [ copyDesktopItems ]
+    ++ lib.optional stdenv.isDarwin desktopToDarwinBundle;
 
   desktopItems = [ (makeDesktopItem {
     name = "Thonny";
@@ -24,7 +25,7 @@ buildPythonApplication rec {
     categories  = [ "Development" "IDE" ];
   }) ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  propagatedBuildInputs = with python3.pkgs; ([
     jedi
     pyserial
     tkinter
@@ -34,8 +35,9 @@ buildPythonApplication rec {
     pyperclip
     asttokens
     send2trash
+  ] ++ lib.optionals stdenv.isLinux [
     dbus-next
-  ];
+  ]);
 
   preInstall = ''
     export HOME=$(mktemp -d)
