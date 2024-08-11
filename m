From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] castxml: nixfmt-rfc-style
Date: Sun, 11 Aug 2024 16:05:30 +0000
Message-ID: <333937.patch.d3b5a5c64cab@nixpkgs.nixlore.dev>
In-Reply-To: <333937@nixpkgs.nixlore.dev>
References: <333937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333937/commits/d3b5a5c64cab4de9938a5c25432b56893c98d708
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/castxml/package.nix | 36 ++++++++++++-----------------
 1 file changed, 15 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ca/castxml/package.nix b/pkgs/by-name/ca/castxml/package.nix
index c4ce27fa9247..ec1710b7071f 100644
--- a/pkgs/by-name/ca/castxml/package.nix
+++ b/pkgs/by-name/ca/castxml/package.nix
@@ -1,7 +1,7 @@
 {
+  lib,
   cmake,
   fetchFromGitHub,
-  lib,
   libffi,
   libxml2,
   llvmPackages,
@@ -29,39 +29,33 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-J4Z/NjCVOq4QS7ncCi87P5YPgqRwFyDAc14uS5T7s6M=";
   };
 
-  nativeBuildInputs = [
-    cmake
-  ]
-  ++ lib.optionals (withManual || withHTML) [
-    sphinx
-  ];
+  nativeBuildInputs = [ cmake ] ++ lib.optionals (withManual || withHTML) [ sphinx ];
 
   buildInputs = [
     libffi
     libxml2
     llvm
     zlib
-  ] ++ lib.optionals (!stdenv.isDarwin) [
-    libclang
-  ];
+  ] ++ lib.optionals (!stdenv.isDarwin) [ libclang ];
 
-  cmakeFlags = [
-    (lib.cmakeOptionType "path" "CLANG_RESOURCE_DIR"
-       "${lib.getLib libclang}/lib/clang/${lib.versions.major libclang.version}")
+  cmakeFlags =
+    [
+      (lib.cmakeOptionType "path" "CLANG_RESOURCE_DIR"
+        "${lib.getLib libclang}/lib/clang/${lib.versions.major libclang.version}"
+      )
 
-    (lib.cmakeBool "SPHINX_HTML" withHTML)
-    (lib.cmakeBool "SPHINX_MAN" withManual)
-  ] ++ lib.optionals stdenv.isDarwin [
-    (lib.cmakeOptionType "path" "Clang_DIR" "${lib.getDev libclang}/lib/cmake/clang")
-  ];
+      (lib.cmakeBool "SPHINX_HTML" withHTML)
+      (lib.cmakeBool "SPHINX_MAN" withManual)
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      (lib.cmakeOptionType "path" "Clang_DIR" "${lib.getDev libclang}/lib/cmake/clang")
+    ];
 
   doCheck = true;
 
   strictDeps = true;
 
-  passthru.tests = testers.testVersion {
-    package = finalAttrs.finalPackage;
-  };
+  passthru.tests = testers.testVersion { package = finalAttrs.finalPackage; };
 
   meta = {
     homepage = "https://github.com/CastXML/CastXML";
