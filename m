From: "satler" <satler@satler.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-codspeed: 2.4.0 -> 2.9.1
Date: Thu, 20 Mar 2025 04:25:39 +0000
Message-ID: <391472.patch.3fda177a8a2d@nixpkgs.nixlore.dev>
In-Reply-To: <391472@nixpkgs.nixlore.dev>
References: <391472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391472/commits/3fda177a8a2d71494a069f0c649ecf6a144ef896
X-GitHub-Login: satler-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/cargo-codspeed/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-codspeed/default.nix b/pkgs/development/tools/rust/cargo-codspeed/default.nix
index 07220d39ecde..be42ec00b39f 100644
--- a/pkgs/development/tools/rust/cargo-codspeed/default.nix
+++ b/pkgs/development/tools/rust/cargo-codspeed/default.nix
@@ -13,17 +13,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-codspeed";
-  version = "2.4.0";
+  version = "2.9.1";
 
   src = fetchFromGitHub {
     owner = "CodSpeedHQ";
     repo = "codspeed-rust";
     rev = "v${version}";
-    hash = "sha256-pi02Bn5m4JoTtCIZvxkiUVKkjmtCShKqZw+AyhaVdyY=";
+    hash = "sha256-q5xsZ8KHuC/Qm+o4xcWbW9Y9VrxHZ+/AxUO8TYEbE74=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-xHA6fe1/0p/PHGV6JcyVir5uGAqJ7qkHObjVqDPGwSY=";
+  cargoHash = "sha256-Ance7Hfl0EOmMfZf3ZqvawrK7scot7WpefLtemHKb+U=";
 
   nativeBuildInputs = [
     curl
@@ -43,6 +43,10 @@ rustPlatform.buildRustPackage rec {
 
   cargoBuildFlags = [ "-p=cargo-codspeed" ];
   cargoTestFlags = cargoBuildFlags;
+  checkFlags = [
+    # requires an extra dependency, blit
+    "--skip=test_package_in_deps_build"
+  ];
 
   env = {
     LIBGIT2_NO_VENDOR = 1;
