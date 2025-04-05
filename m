From: "Pedro Alves" <pta2002@pta2002.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyseerr: 2.3.0 -> 2.5.2
Date: Sat, 05 Apr 2025 15:15:35 +0000
Message-ID: <396365.patch.b3736fc42c32@nixpkgs.nixlore.dev>
In-Reply-To: <396365@nixpkgs.nixlore.dev>
References: <396365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396365/commits/b3736fc42c32879419ea15e1021032d5cd4e6d7c
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyseerr/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/je/jellyseerr/package.nix b/pkgs/by-name/je/jellyseerr/package.nix
index ec60dee5694d..608d73029486 100644
--- a/pkgs/by-name/je/jellyseerr/package.nix
+++ b/pkgs/by-name/je/jellyseerr/package.nix
@@ -6,6 +6,7 @@
   makeWrapper,
   nodejs_22,
   python3,
+  python3Packages,
   sqlite,
   nix-update-script,
 }:
@@ -16,24 +17,25 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "jellyseerr";
-  version = "2.3.0";
+  version = "2.5.2";
 
   src = fetchFromGitHub {
     owner = "Fallenbagel";
     repo = "jellyseerr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vAMuiHcf13CDyOB0k36DXUk+i6K6h/R7dmBLJsMkzNA=";
+    hash = "sha256-EbBvgaTTMA4B7uBwiftIy54oo0K5hCvIAWhBHjeM5WU=";
   };
 
   pnpmDeps = pnpm.fetchDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-iSzs+lMQzcFjUz4K3rYP0I6g/wVz6u49FSQuPHXbVRM=";
+    hash = "sha256-4odVuAhjc9lUxorWOqPd2ODgexk5PDSS2HtFyq0csU0=";
   };
 
   buildInputs = [ sqlite ];
 
   nativeBuildInputs = [
     python3
+    python3Packages.distutils
     nodejs
     makeWrapper
     pnpm.configHook
@@ -63,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
     mkdir -p $out/share
-    cp -r -t $out/share .next node_modules dist public package.json overseerr-api.yml
+    cp -r -t $out/share .next node_modules dist public package.json jellyseerr-api.yml
     runHook postInstall
   '';
 
