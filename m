From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmp-library: init at 3.0.0
Date: Sat, 31 May 2025 20:20:41 +0000
Message-ID: <405747.r2884524518@nixpkgs.nixlore.dev>
In-Reply-To: <405747@nixpkgs.nixlore.dev>
References: <405747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405747#pullrequestreview-2884524518
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Recs made:
1. Reorganize parameter list, placing update script and overridable attr at the bottom.
2. Revise patch comment to be more clear about purpose.
3. Use `lib.cmakeFeature` instead of string literal.
4. Replace `doCheck` with check for cross-comp (this is standard instead of `doCheck = true;`)
5. Reorganize meta attrs.
6. Add `meta.longDescription`.

```patch
diff --git a/pkgs/by-name/pm/pmp-library/package.nix b/pkgs/by-name/pm/pmp-library/package.nix
index d70334dd3738..de3abbc6bd46 100644
--- a/pkgs/by-name/pm/pmp-library/package.nix
+++ b/pkgs/by-name/pm/pmp-library/package.nix
@@ -5,9 +5,6 @@
   cmake,
   eigen,
   gtest,
-  nix-update-script,
-
-  withViewer ? false,
   glew,
   glfw,
   libGL,
@@ -16,8 +13,9 @@
   libXi,
   libXinerama,
   libXrandr,
+  nix-update-script,
+  withViewer ? false,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "pmp-library";
   version = "3.0.0";
@@ -35,7 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];

   patches = [
-    # use embedded imgui since it's not easy to patch
+    # Vendor in nixpkgs libraries for `glew` and `glfw`, imgui is
+    # unvendored due to a build failure
     ./cmake_find_package.patch
   ];

@@ -62,22 +61,31 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "PMP_BUILD_DOCS" false)
     (lib.cmakeBool "PMP_BUILD_EXAMPLES" false)
     (lib.cmakeBool "PMP_BUILD_VIS" withViewer)
-    "-DEIGEN3_INCLUDE_DIR=${eigen}/include/eigen3"
+    (lib.cmakeFeature "EIGEN3_INCLUDE_DIR" "${eigen}/include/eigen3")
   ];

-  doCheck = true;
-  nativeCheckInputs = [
-    gtest
-  ];
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  nativeCheckInputs = [ gtest ];

   passthru.updateScript = nix-update-script { };

   meta = {
-    homepage = "https://www.pmp-library.org";
     description = "Polygon Mesh Processing Library";
+    longDescription = ''
+      The Polygon Mesh Processing Library is a modern C++ open-source
+      library for processing and visualizing polygon surface meshes. Its
+      main features are:
+
+      - An efficient and easy-to-use mesh data structure
+      - Standard algorithms such as decimation, remeshing, subdivision, or smoothing
+      - Ready-to-use visualization tools
+      - Seamless cross-compilation to JavaScript
+    '';
+    homepage = "https://www.pmp-library.org";
     changelog = "https://github.com/pmp-library/pmp-library/blob/${finalAttrs.version}/CHANGELOG.md";
-    platforms = lib.platforms.all;
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ yzx9 ];
+    platforms = lib.platforms.all;
   };
 })
 ```
