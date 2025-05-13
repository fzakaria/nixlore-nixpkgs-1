From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/22] python312Packages.mayavi: unbreak on Darwin
Date: Tue, 13 May 2025 07:28:38 +0000
Message-ID: <406692.patch.7225d9ceff9b@nixpkgs.nixlore.dev>
In-Reply-To: <406692@nixpkgs.nixlore.dev>
References: <406692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406692/commits/7225d9ceff9b50b79bcd416b702ce6674208c7bd
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mayavi/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/mayavi/default.nix b/pkgs/development/python-modules/mayavi/default.nix
index 046ef18f3628..540b401fcbe6 100644
--- a/pkgs/development/python-modules/mayavi/default.nix
+++ b/pkgs/development/python-modules/mayavi/default.nix
@@ -11,7 +11,6 @@
   pyqt5,
   pythonOlder,
   pythonAtLeast,
-  stdenv,
   traitsui,
   vtk,
   wrapQtAppsHook,
@@ -60,8 +59,5 @@ buildPythonPackage rec {
     license = licenses.bsdOriginal;
     maintainers = with maintainers; [ ];
     mainProgram = "mayavi2";
-    # Fails during stripping with:
-    # The file was not recognized as a valid object file
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }
