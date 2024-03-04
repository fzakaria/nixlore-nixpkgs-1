From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpPackages.deployer: 6.8.0 -> 7.3.3
Date: Mon, 04 Mar 2024 13:45:03 +0000
Message-ID: <293250.patch.68e6822ed298@nixpkgs.nixlore.dev>
In-Reply-To: <293250@nixpkgs.nixlore.dev>
References: <293250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293250/commits/68e6822ed298d7723eab65a3b190782f10f0a92f
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/deployphp/deployer/compare/v6.8.0...v7.3.3
---
 .../php-packages/deployer/default.nix          | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/php-packages/deployer/default.nix b/pkgs/development/php-packages/deployer/default.nix
index bd15bb7db856..f690aed5b203 100644
--- a/pkgs/development/php-packages/deployer/default.nix
+++ b/pkgs/development/php-packages/deployer/default.nix
@@ -2,16 +2,19 @@
 
 mkDerivation rec {
   pname = "deployer";
-  version = "6.8.0";
+  version = "7.3.3";
 
   src = fetchurl {
-    url = "https://deployer.org/releases/v${version}/${pname}.phar";
-    sha256 = "09mxwfa7yszsiljbkxpsd4sghqngl08cn18v4g1fbsxp3ib3kxi5";
+    url = "https://github.com/deployphp/deployer/releases/download/v${version}/${pname}.phar";
+    hash = "sha256-6F9o7u+BjXsJv1CUawBsCgltIwaeJodVluJjEKbQanY=";
   };
 
   dontUnpack = true;
 
-  nativeBuildInputs = [ makeWrapper installShellFiles ];
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ];
 
   installPhase = ''
     runHook preInstall
@@ -21,15 +24,16 @@ mkDerivation rec {
 
     # fish support currently broken: https://github.com/deployphp/deployer/issues/2527
     installShellCompletion --cmd dep \
-      --bash <($out/bin/dep autocomplete --install) \
-      --zsh <($out/bin/dep autocomplete --install)
+      --bash <($out/bin/dep completion) \
+      --zsh <($out/bin/dep completion)
     runHook postInstall
   '';
 
   meta = with lib; {
+    changelog = "https://github.com/deployphp/deployer/releases/tag/v${version}";
     description = "A deployment tool for PHP";
-    license = licenses.mit;
     homepage = "https://deployer.org/";
+    license = licenses.mit;
     mainProgram = "dep";
     maintainers = with maintainers; teams.php.members;
   };
