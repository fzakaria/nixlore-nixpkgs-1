From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mermaid-cli: simplify build script
Date: Sun, 12 Jan 2025 23:27:00 +0000
Message-ID: <373315.patch.b7575cde4b58@nixpkgs.nixlore.dev>
In-Reply-To: <373315@nixpkgs.nixlore.dev>
References: <373315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373315/commits/b7575cde4b58d256686507b10a0ae9a7520ebae5
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mermaid-cli/package.nix | 27 +------------------------
 1 file changed, 1 insertion(+), 26 deletions(-)

diff --git a/pkgs/by-name/me/mermaid-cli/package.nix b/pkgs/by-name/me/mermaid-cli/package.nix
index 91115ea7faa7..058bf0dcde6d 100644
--- a/pkgs/by-name/me/mermaid-cli/package.nix
+++ b/pkgs/by-name/me/mermaid-cli/package.nix
@@ -3,8 +3,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  makeWrapper,
-  nodejs,
   chromium,
 }:
 let
@@ -28,36 +26,13 @@ buildNpmPackage {
 
   npmDepsHash = "sha256-lrj3lSCfqUfUFvtnJ/ELNUFE9kNTC4apnGrYxYmkUtE=";
 
-  nativeBuildInputs = [
-    makeWrapper
-    nodejs
-  ];
-
   env = {
     PUPPETEER_SKIP_DOWNLOAD = true;
   };
 
   npmBuildScript = "prepare";
 
-  installPhase =
-    ''
-      runHook preInstall
-
-      npm --omit=dev --include=peer --ignore-scripts install
-
-      mkdir -p "$out/lib/node_modules/@mermaid-js/mermaid-cli"
-      cp -r . "$out/lib/node_modules/@mermaid-js/mermaid-cli"
-
-      makeWrapper "${nodejs}/bin/node" "$out/bin/mmdc" \
-    ''
-    + lib.optionalString (lib.meta.availableOn stdenv.hostPlatform chromium) ''
-      --set PUPPETEER_EXECUTABLE_PATH '${lib.getExe chromium}' \
-    ''
-    + ''
-        --add-flags "$out/lib/node_modules/@mermaid-js/mermaid-cli/src/cli.js"
-
-      runHook postInstall
-    '';
+  makeWrapperArgs = lib.lists.optional (lib.meta.availableOn stdenv.hostPlatform chromium) "--set PUPPETEER_EXECUTABLE_PATH '${lib.getExe chromium}'";
 
   meta = {
     description = "Generation of diagrams from text in a similar manner as markdown";
