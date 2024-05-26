From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] textlint: make textlint pluggable with passthru.withPackages
Date: Sun, 26 May 2024 00:24:23 +0000
Message-ID: <314719.patch.d25bcd6bda96@nixpkgs.nixlore.dev>
In-Reply-To: <314719@nixpkgs.nixlore.dev>
References: <314719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314719/commits/d25bcd6bda9676e88dae48794f8b084c15e0e09d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

textlint isn't useful without rules and plugins.
This change will allow to provide a wrapper that can use them, using
`textlint.withPackages [ xxx ]` like the Python environment.

(cherry picked from commit cd59be301d5c005db23c8499cdcd358849983542)
---
 pkgs/by-name/te/textlint/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/te/textlint/package.nix b/pkgs/by-name/te/textlint/package.nix
index a15277831c2a..b4270876f41b 100644
--- a/pkgs/by-name/te/textlint/package.nix
+++ b/pkgs/by-name/te/textlint/package.nix
@@ -4,6 +4,9 @@
   fetchFromGitHub,
   autoconf,
   automake,
+  makeWrapper,
+  runCommand,
+  textlint,
 }:
 
 buildNpmPackage rec {
@@ -48,6 +51,15 @@ buildNpmPackage rec {
     runHook postInstall
   '';
 
+  passthru = {
+    withPackages =
+      ps:
+      runCommand "textlint-with-packages" { nativeBuildInputs = [ makeWrapper ]; } ''
+        makeWrapper ${textlint}/bin/textlint $out/bin/textlint \
+          --set NODE_PATH ${lib.makeSearchPath "lib/node_modules" ps}
+      '';
+  };
+
   meta = {
     description = "The pluggable natural language linter for text and markdown";
     homepage = "https://github.com/textlint/textlint";
