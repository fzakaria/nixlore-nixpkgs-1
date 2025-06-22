From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lcov: let patchShebangsAuto handle the fixing of the host paths
Date: Sun, 22 Jun 2025 17:50:50 +0000
Message-ID: <419049.patch.2508db480223@nixpkgs.nixlore.dev>
In-Reply-To: <419049@nixpkgs.nixlore.dev>
References: <419049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419049/commits/2508db480223d337f621908eb439d040d0742585
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lc/lcov/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/lc/lcov/package.nix b/pkgs/by-name/lc/lcov/package.nix
index 944c6b4bb853..9930d50ead73 100644
--- a/pkgs/by-name/lc/lcov/package.nix
+++ b/pkgs/by-name/lc/lcov/package.nix
@@ -44,8 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   preBuild = ''
     patchShebangs --build bin/{fix.pl,get_version.sh} tests/*/*
-    patchShebangs --host bin/{gen*,lcov,perl2lcov}
-    makeFlagsArray=(PREFIX=$out LCOV_PERL_PATH=${lib.getExe perl})
+    makeFlagsArray=(PREFIX=$out)
   '';
 
   postInstall = ''
