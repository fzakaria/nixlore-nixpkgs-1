From: "Kamil Monicz" <kamil@monicz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mapserver: try to fix darwin install
Date: Wed, 18 Jun 2025 10:13:48 +0000
Message-ID: <417795.patch.8c7853036087@nixpkgs.nixlore.dev>
In-Reply-To: <417795@nixpkgs.nixlore.dev>
References: <417795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417795/commits/8c7853036087ac56c0a1cde8b51cd8972b15d5b2
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mapserver/package.nix | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ma/mapserver/package.nix b/pkgs/by-name/ma/mapserver/package.nix
index 8e2dc6fc06e2..3e55add4cd8a 100644
--- a/pkgs/by-name/ma/mapserver/package.nix
+++ b/pkgs/by-name/ma/mapserver/package.nix
@@ -70,18 +70,22 @@ stdenv.mkDerivation rec {
     zlib
   ] ++ lib.optional withPython python3;
 
-  cmakeFlags = [
-    (lib.cmakeBool "WITH_KML" true)
-    (lib.cmakeBool "WITH_SOS" true)
-    (lib.cmakeBool "WITH_RSVG" true)
-    (lib.cmakeBool "WITH_CURL" true)
-    (lib.cmakeBool "WITH_CLIENT_WMS" true)
-    (lib.cmakeBool "WITH_CLIENT_WFS" true)
-    (lib.cmakeBool "WITH_PYTHON" withPython)
+  cmakeFlags =
+    [
+      (lib.cmakeBool "WITH_KML" true)
+      (lib.cmakeBool "WITH_SOS" true)
+      (lib.cmakeBool "WITH_RSVG" true)
+      (lib.cmakeBool "WITH_CURL" true)
+      (lib.cmakeBool "WITH_CLIENT_WMS" true)
+      (lib.cmakeBool "WITH_CLIENT_WFS" true)
+      (lib.cmakeBool "WITH_PYTHON" withPython)
 
-    # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
-    (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
-  ];
+      # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
+      (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
+    ]
+    ++ lib.optionals stdenv.buildPlatform.isDarwin [
+      (lib.cmakeFeature "CMAKE_INSTALL_RPATH" "${placeholder "out"}/lib")
+    ];
 
   postInstall = lib.optionalString withPython ''
     mkdir -p $out/${python3.sitePackages}
