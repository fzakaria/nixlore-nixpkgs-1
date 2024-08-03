From: "Zebreus" <zebreus@zebre.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] photini: fix build by using pyside6
Date: Sat, 03 Aug 2024 14:37:52 +0000
Message-ID: <332006.patch.349cf6ba9cf3@nixpkgs.nixlore.dev>
In-Reply-To: <332006@nixpkgs.nixlore.dev>
References: <332006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332006/commits/349cf6ba9cf3d02190f1c845421ed531ac47dd48
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

photini does not like the dev version of pyqt6 so this commit uses pyside6 instead
---
 pkgs/by-name/ph/photini/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ph/photini/package.nix b/pkgs/by-name/ph/photini/package.nix
index 732c835edfbe..4ee4451bfac8 100644
--- a/pkgs/by-name/ph/photini/package.nix
+++ b/pkgs/by-name/ph/photini/package.nix
@@ -19,8 +19,7 @@ python3Packages.buildPythonApplication rec {
 
   build-system = with python3Packages; [ setuptools-scm ];
   dependencies = with python3Packages; [
-    pyqt6
-    pyqt6-webengine
+    pyside6
     cachetools
     appdirs
     chardet
@@ -33,6 +32,7 @@ python3Packages.buildPythonApplication rec {
     gpxpy
     keyring
     pillow
+    toml
   ];
 
   passthru.updateScript = gitUpdater { };
