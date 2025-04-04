From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] argyllcms: make build on Darwin
Date: Fri, 04 Apr 2025 23:56:56 +0000
Message-ID: <396152.patch.9b7628026b60@nixpkgs.nixlore.dev>
In-Reply-To: <396152@nixpkgs.nixlore.dev>
References: <396152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396152/commits/9b7628026b60d87c69e41a838cd6dac864339e83
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argyllcms/package.nix | 43 +++++++++++++++------------
 1 file changed, 24 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ar/argyllcms/package.nix b/pkgs/by-name/ar/argyllcms/package.nix
index 86b7a26ea8c7..cb118ec25c09 100644
--- a/pkgs/by-name/ar/argyllcms/package.nix
+++ b/pkgs/by-name/ar/argyllcms/package.nix
@@ -120,8 +120,10 @@ stdenv.mkDerivation rec {
 
         LINKFLAGS +=
           ${lib.concatStringsSep " " (map (x: "-L${x}/lib") buildInputs)}
-          -lrt -lX11 -lXext -lXxf86vm -lXinerama -lXrandr -lXau -lXdmcp -lXss
-          -ljpeg -ltiff -lpng -lssl -lz ;
+          ${lib.optionalString stdenv.hostPlatform.isLinux "-lrt -lX11 -lXext -lXxf86vm -lXinerama -lXrandr -lXau -lXdmcp -lXss"}
+          ${lib.optionalString stdenv.hostPlatform.isDarwin "-framework IOKit"}
+          -ljpeg -ltiff -lpng -lssl -lz
+          ;
       '';
     in
     ''
@@ -133,22 +135,25 @@ stdenv.mkDerivation rec {
       export AR="$AR rusc"
     '';
 
-  buildInputs = [
-    libtiff
-    libjpeg
-    libpng
-    libx11
-    libxxf86vm
-    libxrandr
-    libxinerama
-    libxext
-    libxrender
-    libxscrnsaver
-    libxdmcp
-    libxau
-    openssl
-    zlib
-  ];
+  buildInputs =
+    [
+      libtiff
+      libjpeg
+      libpng
+      openssl
+      zlib
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      libx11
+      libxxf86vm
+      libxrandr
+      libxinerama
+      libxext
+      libxrender
+      libxscrnsaver
+      libxdmcp
+      libxau
+    ];
 
   buildFlags = [ "all" ];
 
@@ -189,6 +194,6 @@ stdenv.mkDerivation rec {
     description = "Color management system (compatible with ICC)";
     license = lib.licenses.gpl3;
     maintainers = [ ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 }
