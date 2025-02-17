From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.mayavi: mark as broken on darwin
Date: Mon, 17 Feb 2025 23:13:19 +0000
Message-ID: <382970.patch.21fe7f239cdd@nixpkgs.nixlore.dev>
In-Reply-To: <382970@nixpkgs.nixlore.dev>
References: <382970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382970/commits/21fe7f239cddf0ec87a616aa8dfd669514790650
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mayavi/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/mayavi/default.nix b/pkgs/development/python-modules/mayavi/default.nix
index 540b401fcbe6..046ef18f3628 100644
--- a/pkgs/development/python-modules/mayavi/default.nix
+++ b/pkgs/development/python-modules/mayavi/default.nix
@@ -11,6 +11,7 @@
   pyqt5,
   pythonOlder,
   pythonAtLeast,
+  stdenv,
   traitsui,
   vtk,
   wrapQtAppsHook,
@@ -59,5 +60,8 @@ buildPythonPackage rec {
     license = licenses.bsdOriginal;
     maintainers = with maintainers; [ ];
     mainProgram = "mayavi2";
+    # Fails during stripping with:
+    # The file was not recognized as a valid object file
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
