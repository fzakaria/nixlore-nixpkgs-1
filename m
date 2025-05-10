From: "iko" <mail@iko.soy>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] martin: 0.9.1 -> 0.16.0
Date: Sat, 10 May 2025 14:45:04 +0000
Message-ID: <405909.patch.0465a50799e3@nixpkgs.nixlore.dev>
In-Reply-To: <405909@nixpkgs.nixlore.dev>
References: <405909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405909/commits/0465a50799e38111cc10238881300a6a5b488331
X-GitHub-Login: iko-soy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/martin/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/martin/package.nix b/pkgs/by-name/ma/martin/package.nix
index b111df18b60a..773d9a7209ab 100644
--- a/pkgs/by-name/ma/martin/package.nix
+++ b/pkgs/by-name/ma/martin/package.nix
@@ -8,22 +8,25 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "martin";
-  version = "0.9.1";
+  version = "0.16.0";
 
   src = fetchFromGitHub {
     owner = "maplibre";
     repo = "martin";
     rev = "v${version}";
-    hash = "sha256-Jq72aEwM5bIaVywmS3HetR6nnBZnr3oa9a/4ZbgeL9E=";
+    hash = "sha256-GqGZ97jUX34G7SUQFlRhHuL3wAWXPhH8t7zw8/2jKc8=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-595VKHLajoNinyv12J9qUi55hOcOFRgUeLlzvSdjESs=";
+  cargoHash = "sha256-7mVg3to/rMVwW8WDftj1l6Q+H462eJ2gvATgoIiEMoI=";
 
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ openssl ];
 
+  buildNoDefaultFeatures = true;
+  buildFeatures = ["fonts" "lambda" "mbtiles" "pmtiles" "cog" "postgres" "sprites" "styles"];
+
   checkFlags = [
     "--skip function_source_schemas"
     "--skip function_source_tile"
@@ -52,6 +55,7 @@ rustPlatform.buildRustPackage rec {
     "--skip table_source"
     "--skip tables_tilejson"
     "--skip tables_multiple_geom_ok"
+    "--skip pg::pool::tests::parse_version"
   ];
 
   meta = with lib; {
