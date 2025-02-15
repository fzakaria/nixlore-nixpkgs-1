From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flips: unstable-2023-03-15 -> 196
Date: Sat, 15 Feb 2025 17:59:02 +0000
Message-ID: <382373.patch.4226b2107059@nixpkgs.nixlore.dev>
In-Reply-To: <382373@nixpkgs.nixlore.dev>
References: <382373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382373/commits/4226b2107059433ceb256025236235df1aefa761
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flips/package.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fl/flips/package.nix b/pkgs/by-name/fl/flips/package.nix
index d6a7a808243d..7530ded0be17 100644
--- a/pkgs/by-name/fl/flips/package.nix
+++ b/pkgs/by-name/fl/flips/package.nix
@@ -8,15 +8,15 @@
   wrapGAppsHook3,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "flips";
-  version = "unstable-2023-03-15";
+  version = "196";
 
   src = fetchFromGitHub {
     owner = "Alcaro";
     repo = "Flips";
-    rev = "fdd5c6e34285beef5b9be759c9b91390df486c66";
-    hash = "sha256-uuHgpt7aWqiMTUILm5tAEGGeZrls3g/DdylYQgsfpTw=";
+    tag = "v${version}";
+    hash = "sha256-lQ88Iz607AcVzvN/jLGhOn7qiRe9pau9oQcLMt7JIT8=";
   };
 
   nativeBuildInputs = [
@@ -29,11 +29,6 @@ stdenv.mkDerivation {
   ];
   patches = [ ./use-system-libdivsufsort.patch ];
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
-  buildPhase = ''
-    runHook preBuild
-    ./make.sh
-    runHook postBuild
-  '';
 
   meta = with lib; {
     description = "Patcher for IPS and BPS files";
