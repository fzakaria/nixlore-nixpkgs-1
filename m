From: "Guillaume Racicot" <dev@gracicot.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vcpkg-tool: set VCPKG_ROOT in testWrapper
Date: Tue, 11 Feb 2025 19:06:48 +0000
Message-ID: <381254.patch.ff6fa7faae5b@nixpkgs.nixlore.dev>
In-Reply-To: <381254@nixpkgs.nixlore.dev>
References: <381254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381254/commits/ff6fa7faae5b9b8198fc598e3a76e49c8f008504
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcpkg-tool/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vc/vcpkg-tool/package.nix b/pkgs/by-name/vc/vcpkg-tool/package.nix
index a5204fbbf2fd..5dc50afcfce6 100644
--- a/pkgs/by-name/vc/vcpkg-tool/package.nix
+++ b/pkgs/by-name/vc/vcpkg-tool/package.nix
@@ -178,6 +178,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.tests = {
     testWrapper = runCommand "vcpkg-tool-test-wrapper" { buildInputs = [ finalAttrs.finalPackage ]; } ''
       export NIX_VCPKG_DEBUG_PRINT_ENVVARS=true
+      export VCPKG_ROOT=.
       vcpkg --x-packages-root="test" --x-install-root="test2" contact > "$out"
 
       cat "$out" | head -n 4 | diff - ${writeText "vcpkg-tool-test-wrapper-expected" ''
