From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emilua: 0.11.1 -> 0.11.4
Date: Wed, 05 Feb 2025 19:39:06 +0000
Message-ID: <379682.patch.1b6c3ba55044@nixpkgs.nixlore.dev>
In-Reply-To: <379682@nixpkgs.nixlore.dev>
References: <379682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379682/commits/1b6c3ba55044f65471f8d7cb63a71f408d568737
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/emilua/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/interpreters/emilua/default.nix b/pkgs/development/interpreters/emilua/default.nix
index dfeb38ab2b85..c72ee4b4bc02 100644
--- a/pkgs/development/interpreters/emilua/default.nix
+++ b/pkgs/development/interpreters/emilua/default.nix
@@ -51,15 +51,15 @@ let
   };
 in
 
-stdenv.mkDerivation (self: {
+stdenv.mkDerivation (finalAttrs: {
   pname = "emilua";
-  version = "0.11.1";
+  version = "0.11.4";
 
   src = fetchFromGitLab {
     owner = "emilua";
     repo = "emilua";
-    tag = "v${self.version}";
-    hash = "sha256-Kl2atD3ejPSbwk9ByQrZrqBrHT4Wk+3AY3tvRC3jOCI=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CVEBFySsGT0f16Dim1Pw1GdDM0fWUKieRZyxHaDH3O4=";
   };
 
   propagatedBuildInputs = [
@@ -116,13 +116,13 @@ stdenv.mkDerivation (self: {
     mkdir -p $out/nix-support
     cp ${./setup-hook.sh} $out/nix-support/setup-hook
     substituteInPlace $out/nix-support/setup-hook \
-      --replace @sitePackages@ "${self.passthru.sitePackages}"
+      --replace-fail @sitePackages@ "${finalAttrs.passthru.sitePackages}"
   '';
 
   passthru = {
     updateScript = gitUpdater { rev-prefix = "v"; };
     inherit boost;
-    sitePackages = "lib/emilua-${(lib.concatStringsSep "." (lib.take 2 (lib.splitVersion self.version)))}";
+    sitePackages = "lib/emilua-${(lib.concatStringsSep "." (lib.take 2 (lib.splitVersion finalAttrs.version)))}";
     tests.with-io-uring = emilua.override { enableIoUring = true; };
   };
 
