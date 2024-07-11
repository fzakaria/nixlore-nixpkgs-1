From: "Peter Kling" <peter.kling@uni-hamburg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] avoid unnecessary files in wrapper-lib's source directory in the nix store
Date: Thu, 11 Jul 2024 09:52:28 +0000
Message-ID: <326272.patch.3399a775842d@nixpkgs.nixlore.dev>
In-Reply-To: <326272@nixpkgs.nixlore.dev>
References: <326272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326272/commits/3399a775842df763632593a374937039cf4e004a
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/li/libfprint-2-tod1-broadcom/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
index 0a9da8a0cb1a..449f7aba3702 100644
--- a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
+++ b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
@@ -22,16 +22,22 @@ let
     inherit version;
   };
 
-  # wraps `fopen()` for finding firmware files
   wrapperLibName = "wrapper-lib.so";
+  wrapperLibSource = "wrapper-lib.c";
+
+  # wraps `fopen()` for finding firmware files
   wrapperLib = stdenv.mkDerivation {
     pname = "${pname}-wrapper-lib";
     inherit version;
 
-    src = ./.;
+    src = builtins.path {
+      name = "${pname}-source";
+      path = ./.;
+      filter = (path: type: baseNameOf path == wrapperLibSource);
+    };
 
     postPatch = ''
-      substitute wrapper-lib.c lib.c \
+      substitute ${wrapperLibSource} lib.c \
         --subst-var-by to "${src}/var/lib/fprint/fw"
       cc -fPIC -shared lib.c -o ${wrapperLibName}
     '';
