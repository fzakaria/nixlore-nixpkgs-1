From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] omnom: mv omnom-addons to passthru
Date: Tue, 01 Jul 2025 06:39:08 +0000
Message-ID: <421398.patch.57177df8c650@nixpkgs.nixlore.dev>
In-Reply-To: <421398@nixpkgs.nixlore.dev>
References: <421398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421398/commits/57177df8c650a0ccff892b76516371fc14149f94
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omnom/package.nix | 82 +++++++++++++++----------------
 1 file changed, 41 insertions(+), 41 deletions(-)

diff --git a/pkgs/by-name/om/omnom/package.nix b/pkgs/by-name/om/omnom/package.nix
index 8074a8ce4f94..ecfcc0e3ebb7 100644
--- a/pkgs/by-name/om/omnom/package.nix
+++ b/pkgs/by-name/om/omnom/package.nix
@@ -34,46 +34,12 @@ buildGoModule (finalAttrs: {
     "-w"
   ];
 
-  postBuild =
-    let
-      omnom-addons = buildNpmPackage {
-        pname = "omnom-addons";
-        inherit (finalAttrs) version src;
-
-        npmDepsHash = "sha256-sUn5IvcHWJ/yaqeGz9SGvGx9HHAlrcnS0lJxIxUVS6M=";
-        sourceRoot = "${finalAttrs.src.name}/ext";
-        npmPackFlags = [ "--ignore-scripts" ];
-
-        nativeBuildInputs = [ zip ];
-
-        # Fix path for the `static` directory
-        postConfigure = ''
-          substituteInPlace webpack.config.js \
-          --replace-fail '"..", ".."' '".."'
-        '';
-
-        postBuild = ''
-          mkdir -p $out
-
-          zip -r "$out/omnom_ext_src.zip" README.md src utils package* webpack.config.js
-
-          pushd build
-            zip "$out/omnom_ext_chrome.zip" ./* icons/* -x manifest_ff.json
-            zip "$out/omnom_ext_firefox.zip" ./* icons/* -x manifest_ff.json
-          popd
-        '';
-
-        postCheck = ''
-          npm run build-test
-        '';
-      };
-    in
-    ''
-      mkdir -p $out/share/addons
-
-      # Copy Firefox and Chrome addons
-      cp -r ${omnom-addons}/*.zip $out/share/addons
-    '';
+  postBuild = ''
+    mkdir -p $out/share/addons
+
+    # Copy Firefox and Chrome addons
+    cp -r ${finalAttrs.passthru.omnom-addons}/*.zip $out/share/addons
+  '';
 
   postInstall = ''
     mkdir -p $out/share/examples
@@ -82,7 +48,41 @@ buildGoModule (finalAttrs: {
     cp config.yml_sample $out/share/examples/config.yml
   '';
 
-  passthru.tests = nixosTests.omnom;
+  passthru = {
+    omnom-addons = buildNpmPackage (finalAttrs': {
+      pname = "omnom-addons";
+      inherit (finalAttrs) version src;
+
+      npmDepsHash = "sha256-sUn5IvcHWJ/yaqeGz9SGvGx9HHAlrcnS0lJxIxUVS6M=";
+      sourceRoot = "${finalAttrs'.src.name}/ext";
+      npmPackFlags = [ "--ignore-scripts" ];
+
+      nativeBuildInputs = [ zip ];
+
+      # Fix path for the `static` directory
+      postConfigure = ''
+        substituteInPlace webpack.config.js \
+        --replace-fail '"..", ".."' '".."'
+      '';
+
+      postBuild = ''
+        mkdir -p $out
+
+        zip -r "$out/omnom_ext_src.zip" README.md src utils package* webpack.config.js
+
+        pushd build
+          zip "$out/omnom_ext_chrome.zip" ./* icons/* -x manifest_ff.json
+          zip "$out/omnom_ext_firefox.zip" ./* icons/* -x manifest_ff.json
+        popd
+      '';
+
+      postCheck = ''
+        npm run build-test
+      '';
+    });
+
+    tests = nixosTests.omnom;
+  };
 
   meta = {
     description = "Webpage bookmarking and snapshotting service";
