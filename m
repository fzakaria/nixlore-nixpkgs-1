From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/39] set string for version instead of file
Date: Fri, 07 Jun 2024 04:07:01 +0000
Message-ID: <317900.patch.7aa27fde4a21@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/7aa27fde4a21027c2617e62c255b8164675a9bd8
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/generic.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index b689913ca979..ed8358cf8bca 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -68,14 +68,16 @@ stdenv.mkDerivation rec {
       macosProductVersion = pkgs.runCommand "macos-product-version" { } ''
         echo -n $(${darwin.DarwinTools}/bin/sw_vers -productVersion) > $out
       '';
+      macosProductVersionStr = builtins.readFile "${macosProductVersion}";
       macosPlatformVersion = pkgs.runCommand "macos-platform-version" { } ''
         echo -n $(${darwin.DarwinTools}/bin/xcrun --show-sdk-version) > $out
       '';
+      macosPlatformVersionStr = builtins.readFile "${macosPlatformVersion}";
     in [
       # TODO: figure out how to build deps on darwin
       "USE_BINARYBUILDER=1"
-      "MACOS_PRODUCT_VERSION=${macosProductVersion}"
-      "MACOS_PLATFORM_VERSION=${macosPlatformVersion}"
+      "MACOS_PRODUCT_VERSION=${macosProductVersionStr}"
+      "MACOS_PLATFORM_VERSION=${macosPlatformVersionStr}"
     ])
   ++ lib.optionals (!stdenv.isDarwin) [
     "USE_BINARYBUILDER=0"
