From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jq: 1.8.0 -> 1.8.1
Date: Tue, 01 Jul 2025 13:04:39 +0000
Message-ID: <421497.patch.0ad0253c091f@nixpkgs.nixlore.dev>
In-Reply-To: <421497@nixpkgs.nixlore.dev>
References: <421497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421497/commits/0ad0253c091fc1b8bd9acbc72bcf45c14cf7d0f5
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jqlang/jq/releases/tag/jq-1.8.1
---
 pkgs/by-name/jq/jq/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
index 5d3a7c3aa975..5193a5f5263a 100644
--- a/pkgs/by-name/jq/jq/package.nix
+++ b/pkgs/by-name/jq/jq/package.nix
@@ -14,12 +14,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jq";
-  version = "1.8.0";
+  version = "1.8.1";
 
   # Note: do not use fetchpatch or fetchFromGitHub to keep this package available in __bootPackages
   src = fetchurl {
     url = "https://github.com/jqlang/jq/releases/download/jq-${finalAttrs.version}/jq-${finalAttrs.version}.tar.gz";
-    hash = "sha256-kYEVd/kdmmGV/1DCv/7JtyyEKdwF7D6gIv2VwG0rMZw=";
+    hash = "sha256-K+ZOcSnOyxHVkGKQ66EK9pT7nj5/n8IIoxHcM8qDfrA=";
   };
 
   outputs = [
@@ -123,14 +123,15 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/jqlang/jq/releases/tag/jq-${finalAttrs.version}";
     description = "Lightweight and flexible command-line JSON processor";
     homepage = "https://jqlang.github.io/jq/";
+    downloadPage = "https://jqlang.github.io/jq/download/";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       raskin
       artturin
       ncfavier
+      jk
     ];
     platforms = lib.platforms.unix;
-    downloadPage = "https://jqlang.github.io/jq/download/";
     mainProgram = "jq";
   };
 })
