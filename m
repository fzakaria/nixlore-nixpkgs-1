From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/39] finally got xcrun correct
Date: Fri, 07 Jun 2024 04:07:04 +0000
Message-ID: <317900.patch.20740f5a9208@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/20740f5a92081b6624311ece16f87841e5a5273d
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/generic.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index 58904a08f4d6..c3f22943a731 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -66,11 +66,15 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals stdenv.isDarwin (
     let
       macosProductVersion = pkgs.runCommand "macos-product-version" { } ''
+        echo "Running sw_vers..."
         echo -n $(${darwin.DarwinTools}/bin/sw_vers -productVersion) > $out
+        echo "macOS product version: $(cat $out)"
       '';
       macosProductVersionStr = builtins.readFile "${macosProductVersion}";
       macosPlatformVersion = pkgs.runCommand "macos-platform-version" { } ''
-        echo -n $(xcrun --show-sdk-version) > $out
+        echo "Running xcrun..."
+        echo -n $(${pkgs.xcbuild}/bin/xcrun --show-sdk-version) > $out
+        echo "macOS platform version: $(cat $out)"
       '';
       macosPlatformVersionStr = builtins.readFile "${macosPlatformVersion}";
     in [
