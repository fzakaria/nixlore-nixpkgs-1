From: "Olivier LDff" <olivier.ldff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rerun: move wasm app build to `preBuild` hook instead of `configurePhase`
Date: Mon, 13 Jan 2025 14:17:39 +0000
Message-ID: <373461.patch.4d0503e2af42@nixpkgs.nixlore.dev>
In-Reply-To: <373461@nixpkgs.nixlore.dev>
References: <373461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373461/commits/4d0503e2af4219a0d5517462fcf15732d1cbc220
X-GitHub-Login: OlivierLDff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rerun/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
index 3fb91c67988f..8e1e95c61977 100644
--- a/pkgs/by-name/re/rerun/package.nix
+++ b/pkgs/by-name/re/rerun/package.nix
@@ -57,17 +57,13 @@ rustPlatform.buildRustPackage rec {
   # The command is taken from https://github.com/rerun-io/rerun/blob/dd025f1384f9944d785d0fb75ca4ca1cd1792f17/pixi.toml#L198C72-L198C187
   # Note that cargoBuildFeatures reference what buildFeatures is set to in stdenv.mkDerivation,
   # so that user can easily create an overlay to set cargoBuildFeatures to what he needs
-  configurePhase = ''
-    runHook preConfigure
-
+  preBuild = ''
     if [[ " $cargoBuildFeatures " == *" web_viewer "* ]]; then
       echo "Building with web_viewer feature..."
       cargo run -p re_dev_tools -- build-web-viewer --no-default-features --features analytics,grpc,map_view --release -g
     else
       echo "web_viewer feature not enabled, skipping web viewer build."
     fi
-
-    runHook postConfigure
   '';
 
   nativeBuildInputs = [
