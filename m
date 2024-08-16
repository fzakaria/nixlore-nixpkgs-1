From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mermaid-cli: simplify installPhase wrapper
Date: Fri, 16 Aug 2024 16:34:21 +0000
Message-ID: <335153.patch.4cd44a12fd56@nixpkgs.nixlore.dev>
In-Reply-To: <335153@nixpkgs.nixlore.dev>
References: <335153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335153/commits/4cd44a12fd56086fab62cb375dce9ef2a3b8e45b
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mermaid-cli/package.nix | 25 ++++++++++---------------
 1 file changed, 10 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/me/mermaid-cli/package.nix b/pkgs/by-name/me/mermaid-cli/package.nix
index 1678bbd58e85..4c4fa521661c 100644
--- a/pkgs/by-name/me/mermaid-cli/package.nix
+++ b/pkgs/by-name/me/mermaid-cli/package.nix
@@ -53,25 +53,20 @@ stdenv.mkDerivation rec {
     runHook postBuild
   '';
 
-  installPhase =
-    ''
-      runHook preInstall
+  installPhase = ''
+    runHook preInstall
 
-      yarn --offline --production install
+    yarn --offline --production install
 
-      mkdir -p "$out/lib/node_modules/@mermaid-js/mermaid-cli"
-      cp -r . "$out/lib/node_modules/@mermaid-js/mermaid-cli"
+    mkdir -p "$out/lib/node_modules/@mermaid-js/mermaid-cli"
+    cp -r . "$out/lib/node_modules/@mermaid-js/mermaid-cli"
 
-      makeWrapper "${nodejs}/bin/node" "$out/bin/mmdc" \
-    ''
-    + lib.optionalString (lib.meta.availableOn stdenv.hostPlatform chromium) ''
-      --set PUPPETEER_EXECUTABLE_PATH '${lib.getExe chromium}' \
-    ''
-    + ''
-        --add-flags "$out/lib/node_modules/@mermaid-js/mermaid-cli/src/cli.js"
+    makeWrapper "${nodejs}/bin/node" "$out/bin/mmdc" \
+      ${lib.optionalString (lib.meta.availableOn stdenv.hostPlatform chromium) "--set PUPPETEER_EXECUTABLE_PATH ${lib.getExe chromium}"} \
+      --add-flags "$out/lib/node_modules/@mermaid-js/mermaid-cli/src/cli.js"
 
-      runHook postInstall
-    '';
+    runHook postInstall
+  '';
 
   meta = {
     description = "Generation of diagrams from text in a similar manner as markdown";
