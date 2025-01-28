From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lcov: fix and enable strictDeps
Date: Tue, 28 Jan 2025 17:18:24 +0000
Message-ID: <377596.patch.a44dfabfc2e0@nixpkgs.nixlore.dev>
In-Reply-To: <377596@nixpkgs.nixlore.dev>
References: <377596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377596/commits/a44dfabfc2e08b7b840a70d1239fadaa1a260103
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lc/lcov/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lc/lcov/package.nix b/pkgs/by-name/lc/lcov/package.nix
index 62889fb5968e..f88bb14f08b0 100644
--- a/pkgs/by-name/lc/lcov/package.nix
+++ b/pkgs/by-name/lc/lcov/package.nix
@@ -30,16 +30,22 @@ stdenv.mkDerivation rec {
     hash = "sha256-cZdDlOf3IgPQrUNl+wu6Gwecaj+r2xu0eqmlz67TeAI=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    perl
+  ];
 
   buildInputs = [
     perl
     python3
   ];
 
+  strictDeps = true;
+
   preBuild = ''
-    patchShebangs bin/
-    makeFlagsArray=(PREFIX=$out LCOV_PERL_PATH=$(command -v perl))
+    patchShebangs --build bin/{fix.pl,get_version.sh} tests/*/*
+    patchShebangs --host bin/{gen*,lcov,perl2lcov}
+    makeFlagsArray=(PREFIX=$out LCOV_PERL_PATH=${lib.getExe perl})
   '';
 
   postInstall = ''
