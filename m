From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commitlint-rs: 0.1.12 -> 0.2.2 (#361660)
Date: Mon, 09 Dec 2024 19:18:08 +0000
Message-ID: <363693.patch.afb72317cccf@nixpkgs.nixlore.dev>
In-Reply-To: <363693@nixpkgs.nixlore.dev>
References: <363693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363693/commits/afb72317cccfb4e4de4554f9aed31aac78aa94bc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/KeisukeYamashita/commitlint-rs/releases/tag/v0.2.2
Diff: https://github.com/KeisukeYamashita/commitlint-rs/compare/v0.1.12...v0.2.2
(cherry picked from commit 8853307a2f1505488ca6333bb509dde1de556ae2)
---
 pkgs/by-name/co/commitlint-rs/package.nix | 26 ++++++++++++-----------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/co/commitlint-rs/package.nix b/pkgs/by-name/co/commitlint-rs/package.nix
index c69ace68ee52..7cad93859917 100644
--- a/pkgs/by-name/co/commitlint-rs/package.nix
+++ b/pkgs/by-name/co/commitlint-rs/package.nix
@@ -1,41 +1,43 @@
 {
-  fetchFromGitHub,
   lib,
+  commitlint-rs,
+  fetchFromGitHub,
   nix-update-script,
   rustPlatform,
   testers,
-  commitlint-rs,
 }:
+
 rustPlatform.buildRustPackage rec {
   pname = "commitlint-rs";
-  version = "0.1.12";
+  version = "0.2.2";
 
   src = fetchFromGitHub {
     owner = "KeisukeYamashita";
     repo = "commitlint-rs";
-    rev = "v${version}";
-    hash = "sha256-xDEd3jNmqur+ULjXOReolIDiqvpT2tAHj/IbH2op5Po=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-9az7AJ4NXmisRZiCFTdHQBVatgEIdRuKU6ZEKVHEgnQ=";
   };
-  cargoHash = "sha256-SNOy0B1QARfoueMsCjLZhJsGQy2jTSeFC/D1+R/FH4Y=";
+
+  cargoHash = "sha256-6Ur4s8bMSQR9mfh6apsocle6KDIsQ6gzU5luXH7BP7M=";
 
   passthru = {
-    updateScript = nix-update-script { };
     tests.version = testers.testVersion { package = commitlint-rs; };
+    updateScript = nix-update-script { };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Lint commit messages with conventional commit messages";
     homepage = "https://keisukeyamashita.github.io/commitlint-rs";
     changelog = "https://github.com/KeisukeYamashita/commitlint-rs/releases/tag/${src.rev}";
-    license = with licenses; [
+    license = with lib.licenses; [
       mit
       asl20
     ];
-    mainProgram = "commitlint";
-    platforms = with platforms; unix ++ windows;
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       croissong
       getchoo
     ];
+    mainProgram = "commitlint";
+    platforms = with lib.platforms; unix ++ windows;
   };
 }
