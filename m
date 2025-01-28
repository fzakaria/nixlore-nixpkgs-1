From: "Ben C" <bwc9876@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] owmods-gui: 0.15.0 -> 0.15.1
Date: Tue, 28 Jan 2025 17:11:40 +0000
Message-ID: <377594.patch.d701d7688cb8@nixpkgs.nixlore.dev>
In-Reply-To: <377594@nixpkgs.nixlore.dev>
References: <377594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377594/commits/d701d7688cb8f2a232a3e06fd4c2422b649b4dc5
X-GitHub-Login: Bwc9876
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owmods-gui/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ow/owmods-gui/package.nix b/pkgs/by-name/ow/owmods-gui/package.nix
index 28e477cbf2e8..70a44f9e00d7 100644
--- a/pkgs/by-name/ow/owmods-gui/package.nix
+++ b/pkgs/by-name/ow/owmods-gui/package.nix
@@ -18,16 +18,17 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "owmods-gui";
-  version = "0.15.0";
+  version = "0.15.1";
 
   src = fetchFromGitHub {
     owner = "ow-mods";
     repo = "ow-mod-man";
     tag = "gui_v${version}";
-    hash = "sha256-rTANG+yHE8YfWYUyELoKgj4El+1ZW6vI9NkgADD40pw=";
+    hash = "sha256-NIg8heytWUshpoUbaH+RFIvwPBQGXL6yaGKvUuGnxg8=";
   };
 
-  cargoHash = "sha256-rFkh2G7kFuQI7nlZIwaqvt7x9bKLqmWU21YwZu2+wUA=";
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-/fzBvjo6S1jIcCRBp11FMi99lotex4lr5gUVcLEXl9Y=";
 
   buildFeatures = [
     "tauri/custom-protocol"
@@ -63,7 +64,7 @@ rustPlatform.buildRustPackage rec {
         src = "${src}/owmods_gui/frontend";
 
         packageJSON = "${src}/owmods_gui/frontend/package.json";
-        npmDepsHash = "sha256-h6e+hQzd52G3XtufioEYlBuXNu6I+ZTQcNgJaQdaAck=";
+        npmDepsHash = "sha256-QrYi3De0/cbsnRHju1Q5u4nFKH6TvSdpyWYurJ3YyYI=";
 
         postBuild = ''
           cp -r ../dist/ $out
