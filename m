From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/39] use plain xcrun to use xcbuild version
Date: Fri, 07 Jun 2024 04:07:02 +0000
Message-ID: <317900.patch.656164133d6a@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/656164133d6af946fd436affa6485126d33cbb21
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index ed8358cf8bca..f0b6061f91a5 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
       '';
       macosProductVersionStr = builtins.readFile "${macosProductVersion}";
       macosPlatformVersion = pkgs.runCommand "macos-platform-version" { } ''
-        echo -n $(${darwin.DarwinTools}/bin/xcrun --show-sdk-version) > $out
+        xcrun --show-sdk-version > $out
       '';
       macosPlatformVersionStr = builtins.readFile "${macosPlatformVersion}";
     in [
