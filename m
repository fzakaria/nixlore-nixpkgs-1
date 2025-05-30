From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] smtp4dev: fix updateScript
Date: Fri, 30 May 2025 05:22:39 +0000
Message-ID: <412250.patch.fe66468a980e@nixpkgs.nixlore.dev>
In-Reply-To: <412250@nixpkgs.nixlore.dev>
References: <412250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412250/commits/fe66468a980e0375b9b2567d773a10f1078ecf2e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 84c82716821bfff3fbd16f51d35f63416abec6be)
---
 pkgs/by-name/sm/smtp4dev/package.nix | 5 +----
 pkgs/by-name/sm/smtp4dev/update.sh   | 5 +++++
 2 files changed, 6 insertions(+), 4 deletions(-)
 create mode 100755 pkgs/by-name/sm/smtp4dev/update.sh

diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
index 8d397f268941..9bf28dcf869e 100644
--- a/pkgs/by-name/sm/smtp4dev/package.nix
+++ b/pkgs/by-name/sm/smtp4dev/package.nix
@@ -7,7 +7,6 @@
   npmHooks,
   fetchNpmDeps,
   dotnetCorePackages,
-  nix-update-script,
 }:
 
 buildDotnetModule (finalAttrs: {
@@ -48,9 +47,7 @@ buildDotnetModule (finalAttrs: {
     mv $out/bin/Rnwood.Smtp4dev $out/bin/smtp4dev
   '';
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version-regex=^(\\d+\\.\\d+\\.\\d+)$" ];
-  };
+  passthru.updateScript = ./update.sh;
 
   meta = {
     description = "Fake smtp email server for development and testing";
diff --git a/pkgs/by-name/sm/smtp4dev/update.sh b/pkgs/by-name/sm/smtp4dev/update.sh
new file mode 100755
index 000000000000..3f673377909c
--- /dev/null
+++ b/pkgs/by-name/sm/smtp4dev/update.sh
@@ -0,0 +1,5 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix-update
+
+version=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sfL "https://api.github.com/repos/rnwood/smtp4dev/releases/latest" | jq -r .tag_name)
+nix-update --version="$version" smtp4dev
