From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/39] fix newlines in saved platform version
Date: Fri, 07 Jun 2024 04:07:03 +0000
Message-ID: <317900.patch.699ecacef970@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/699ecacef970b4aff85be9717d006eab61f232bb
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index f0b6061f91a5..58904a08f4d6 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
       '';
       macosProductVersionStr = builtins.readFile "${macosProductVersion}";
       macosPlatformVersion = pkgs.runCommand "macos-platform-version" { } ''
-        xcrun --show-sdk-version > $out
+        echo -n $(xcrun --show-sdk-version) > $out
       '';
       macosPlatformVersionStr = builtins.readFile "${macosPlatformVersion}";
     in [
