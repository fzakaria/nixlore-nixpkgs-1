From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.pyftgl: fix build on darwin
Date: Sun, 10 Nov 2024 11:41:48 +0000
Message-ID: <354973.patch.8618fe6f96b9@nixpkgs.nixlore.dev>
In-Reply-To: <354973@nixpkgs.nixlore.dev>
References: <354973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354973/commits/8618fe6f96b9daecc98e7d7978bda6feac067191
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyftgl/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pyftgl/default.nix b/pkgs/development/python-modules/pyftgl/default.nix
index 4dd6aa9b6dd6..0bd0cf6a88db 100644
--- a/pkgs/development/python-modules/pyftgl/default.nix
+++ b/pkgs/development/python-modules/pyftgl/default.nix
@@ -28,13 +28,13 @@ buildPythonPackage rec {
     sha256 = "12zcjv4cwwjihiaf74kslrdmmk4bs47h7006gyqfwdfchfjdgg4r";
   };
 
-  postPatch = ''
-    sed -i "s,'boost_python','boost_python${pythonVersion}',g" setup.py
-  '';
-
-  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-    NIX_CFLAGS_COMPILE = "-L${libGL}/Library/Frameworks/OpenGL.framework/Versions/Current/Libraries";
-  };
+  postPatch =
+    ''
+      sed -i "s,'boost_python','boost_python${pythonVersion}',g" setup.py
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      export NIX_CFLAGS_COMPILE+=" -L$SDKROOT/System/Library/Frameworks/OpenGL.framework/Versions/Current/Libraries"
+    '';
 
   buildInputs = [
     boost
