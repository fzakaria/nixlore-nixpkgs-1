From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] msecli: fix typo in runHook
Date: Wed, 05 Mar 2025 12:27:42 +0000
Message-ID: <387278.patch.3f41d626f687@nixpkgs.nixlore.dev>
In-Reply-To: <387278@nixpkgs.nixlore.dev>
References: <387278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387278/commits/3f41d626f687e5c73454d43ba64922aef7d4708d
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msecli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ms/msecli/package.nix b/pkgs/by-name/ms/msecli/package.nix
index ada844bb1d00..c95a246144f3 100644
--- a/pkgs/by-name/ms/msecli/package.nix
+++ b/pkgs/by-name/ms/msecli/package.nix
@@ -38,13 +38,13 @@ stdenv.mkDerivation {
   '';
 
   buildPhase = ''
-    runHook prebuild
+    runHook preBuild
 
     # ignore the exit code as the installer
     # fails at optional steps due to read only FHS
     ${buildEnv}/bin/${buildEnv.pname} -c "./${src.name} --mode unattended --prefix bin || true"
 
-    runHook postbuild
+    runHook postBuild
   '';
 
   installPhase = ''
