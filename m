From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] discord: 0.0.35 -> 0.0.37
Date: Wed, 13 Dec 2023 19:07:21 +0000
Message-ID: <274039.patch.90b96b711ff5@nixpkgs.nixlore.dev>
In-Reply-To: <274039@nixpkgs.nixlore.dev>
References: <274039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274039/commits/90b96b711ff5ea81fe318b3d92c4b3f45ee592a2
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fdb90f8daf5aa2638f54edf75c9425f51c602f28)
---
 .../instant-messengers/discord/default.nix    | 25 ++++++++++---------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index 554314e36a5f..1b3e96f0b7b7 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -1,22 +1,23 @@
 { branch ? "stable", callPackage, fetchurl, lib, stdenv }:
 let
-  versions = if stdenv.isLinux then {
-    stable = "0.0.35";
-    ptb = "0.0.56";
-    canary = "0.0.184";
-    development = "0.0.0";
-  } else {
-    stable = "0.0.284";
-    ptb = "0.0.87";
-    canary = "0.0.340";
-    development = "0.0.2";
-  };
+  versions =
+    if stdenv.isLinux then {
+      stable = "0.0.37";
+      ptb = "0.0.56";
+      canary = "0.0.184";
+      development = "0.0.0";
+    } else {
+      stable = "0.0.284";
+      ptb = "0.0.87";
+      canary = "0.0.340";
+      development = "0.0.2";
+    };
   version = versions.${branch};
   srcs = rec {
     x86_64-linux = {
       stable = fetchurl {
         url = "https://dl.discordapp.net/apps/linux/${version}/discord-${version}.tar.gz";
-        hash = "sha256-VcSRV9LDiUXduRt20kVeAnwinl6FmACQgn//W6eFyys=";
+        hash = "sha256-uyflZ1Zks7M1Re6DxuNUAkIuPY4wFSydf2AGMtIube8=";
       };
       ptb = fetchurl {
         url = "https://dl-ptb.discordapp.net/apps/linux/${version}/discord-ptb-${version}.tar.gz";
