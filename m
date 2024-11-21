From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] omnom: package Firefox and Chrome addons
Date: Thu, 21 Nov 2024 09:10:46 +0000
Message-ID: <357835.patch.9e7cbd109593@nixpkgs.nixlore.dev>
In-Reply-To: <357835@nixpkgs.nixlore.dev>
References: <357835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357835/commits/9e7cbd1095934de179850ec75ef44ed98bdb739a
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omnom/package.nix | 41 ++++++++++++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/om/omnom/package.nix b/pkgs/by-name/om/omnom/package.nix
index 987f6dad7585..2006eaaec624 100644
--- a/pkgs/by-name/om/omnom/package.nix
+++ b/pkgs/by-name/om/omnom/package.nix
@@ -3,9 +3,13 @@
   buildGoModule,
   fetchFromGitHub,
   makeWrapper,
+
+  # for addons
+  buildNpmPackage,
+  zip,
 }:
 
-buildGoModule {
+buildGoModule rec {
   pname = "omnom";
   version = "0-unstable-2024-10-01";
 
@@ -39,6 +43,41 @@ buildGoModule {
       --replace-fail 'debug: true' 'debug: false'
   '';
 
+  postBuild =
+    let
+      omnom-addons = buildNpmPackage {
+        pname = "omnom-addons";
+        inherit version src;
+
+        npmDepsHash = "sha256-sUn5IvcHWJ/yaqeGz9SGvGx9HHAlrcnS0lJxIxUVS6M=";
+        sourceRoot = "${src.name}/ext";
+        npmPackFlags = [ "--ignore-scripts" ];
+
+        nativeBuildInputs = [ zip ];
+
+        postBuild = ''
+          mkdir -p $out
+
+          zip -r "$out/omnom_ext_src.zip" README.md src utils package* webpack.config.js
+
+          pushd build
+            zip "$out/omnom_ext_chrome.zip" ./* icons/* -x manifest_ff.json
+            zip "$out/omnom_ext_firefox.zip" ./* icons/* -x manifest_ff.json
+          popd
+        '';
+
+        postCheck = ''
+          npm run build-test
+        '';
+      };
+    in
+    ''
+      mkdir -p $out/share/addons
+
+      # Copy Firefox and Chrome addons
+      cp -r ${omnom-addons}/*.zip $out/share/addons
+    '';
+
   postInstall = ''
     mkdir -p $out/share
     cp -r config.yml_sample static templates $out/share
