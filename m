From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] deltachat-desktop: ensure libdeltachat version matches jsonrpc-client
Date: Fri, 19 Jan 2024 00:09:53 +0000
Message-ID: <281912.patch.c2905e536256@nixpkgs.nixlore.dev>
In-Reply-To: <281912@nixpkgs.nixlore.dev>
References: <281912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281912/commits/c2905e536256d8d822e3039682f826ca689d3691
X-GitHub-Login: itzwam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 80888d4fd8c6ebe9b3a7ca7b1bd156e804ff173f)
---
 .../instant-messengers/deltachat-desktop/default.nix     | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix b/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix
index f7abc714e184..a946ab60e4db 100644
--- a/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/deltachat-desktop/default.nix
@@ -5,6 +5,7 @@
 , buildGoModule
 , esbuild
 , fetchFromGitHub
+, jq
 , libdeltachat
 , makeDesktopItem
 , makeWrapper
@@ -46,7 +47,15 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-c9ZwShmHIoFJ2mAabKyYkYsCMXqxUf+tAS1a1/7s0qo=";
 
+  postPatch = ''
+    test \
+      $(jq -r '.packages."node_modules/@deltachat/jsonrpc-client".version' package-lock.json) \
+      = $(pkg-config --modversion deltachat) \
+      || (echo "error: libdeltachat version does not match jsonrpc-client" && exit 1)
+  '';
+
   nativeBuildInputs = [
+    jq
     makeWrapper
     pkg-config
     python3
