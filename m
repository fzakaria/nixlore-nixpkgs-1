From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/22] fix: test hashes after fixes
Date: Thu, 15 May 2025 19:12:27 +0000
Message-ID: <407434.patch.1f70ca0adcce@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434/commits/1f70ca0adccef28d0e97c879b765a862671db5bb
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/build-deno-package/binaries/default.nix   | 2 +-
 pkgs/test/build-deno-package/external/default.nix   | 9 ++++++---
 pkgs/test/build-deno-package/workspaces/default.nix | 2 +-
 3 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/test/build-deno-package/binaries/default.nix b/pkgs/test/build-deno-package/binaries/default.nix
index 9b6203392545..349bf1263dec 100644
--- a/pkgs/test/build-deno-package/binaries/default.nix
+++ b/pkgs/test/build-deno-package/binaries/default.nix
@@ -3,7 +3,7 @@
   with-npm-linux = buildDenoPackage rec {
     pname = "test-deno-build-binaries-with-npm-${targetSystem}";
     version = "0.1.0";
-    denoDepsHash = "sha256-qHnbucFuPassVF/OuL3/FKbgehXWEQ/WDbw5icxFUzI=";
+    denoDepsHash = "sha256-k2js/8XsxGVu83rGMJed457orraue8WUZF+JUMMfhVQ=";
     src = nix-gitignore.gitignoreSource [ ] ./with-npm;
     binaryEntrypointPath = "./main.ts";
     targetSystem = "x86_64-linux";
diff --git a/pkgs/test/build-deno-package/external/default.nix b/pkgs/test/build-deno-package/external/default.nix
index 975da1de869d..b8691599e784 100644
--- a/pkgs/test/build-deno-package/external/default.nix
+++ b/pkgs/test/build-deno-package/external/default.nix
@@ -3,7 +3,7 @@
   readma-cli-linux = buildDenoPackage rec {
     pname = "readma-cli";
     version = "2.11.0";
-    denoDepsHash = "sha256-xh+kP3yZvqzVXqypS3YFsIBmU/bp4YiNxvpK3/KlxAA=";
+    denoDepsHash = "sha256-ixet3k6OEWfxVnN/V7vk4qDvoXjA+6bU/JjXk76aThE=";
     src = fetchFromGitHub {
       owner = "elcoosp";
       repo = "readma";
@@ -11,6 +11,9 @@
       hash = "sha256-FVQTn+r7Ztj02vNvqFZIRIsokWeo1tPfFYffK2tvxjA=";
     };
     denoInstallFlags = [
+      "--allow-scripts"
+      "--frozen"
+      "--cached-only"
       "--entrypoint"
       "./cli/mod.ts"
     ];
@@ -20,7 +23,7 @@
   fresh-init-cli-linux = buildDenoPackage {
     pname = "fresh-init-cli";
     version = "";
-    denoDepsHash = "sha256-g+/W0d3PG5QJlxyhKfSUXpnk4qcrew5BwZMvRvJGDzM=";
+    denoDepsHash = "sha256-WlMv431qTt3gw0w/V7lG8LnLkEt8VW1fNpyclzBwMcw=";
     src = fetchFromGitHub {
       owner = "denoland";
       repo = "fresh";
@@ -34,7 +37,7 @@
   invidious-companion-cli-linux = buildDenoPackage {
     pname = "invidious-companion-cli";
     version = "";
-    denoDepsHash = "sha256-z78m/Na2jvUARi4cTQvtFnD6iF7YX9Vzh2D6DBSj/HA=";
+    denoDepsHash = "sha256-sPcvVaVb4VsLI87kiYe3Z3eoXL1uDKwTQMck91cXVnM=";
     src = fetchFromGitHub {
       owner = "iv-org";
       repo = "invidious-companion";
diff --git a/pkgs/test/build-deno-package/workspaces/default.nix b/pkgs/test/build-deno-package/workspaces/default.nix
index b0ad2a9fe6a6..01fe1067ae7f 100644
--- a/pkgs/test/build-deno-package/workspaces/default.nix
+++ b/pkgs/test/build-deno-package/workspaces/default.nix
@@ -3,7 +3,7 @@ rec {
   sub1 = buildDenoPackage {
     pname = "test-deno-build-workspaces-sub1";
     version = "0.1.0";
-    denoDepsHash = "sha256-71Gz9ALWG0VKedz3mx7QORpJnY5tzPeHDUrltCWwASE=";
+    denoDepsHash = "sha256-imraVvtIJqi31aaWv7U1ODVRmOuou1ZR++z7QqnTPr0=";
     src = nix-gitignore.gitignoreSource [ ] ./.;
     denoWorkspacePath = "./sub1";
     extraTaskFlags = [
