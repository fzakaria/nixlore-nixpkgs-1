From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] darwin.system_cmds: 1012 -> 1012.60.2
Date: Sun, 23 Feb 2025 15:59:10 +0000
Message-ID: <384543.patch.0868e9ebecc9@nixpkgs.nixlore.dev>
In-Reply-To: <384543@nixpkgs.nixlore.dev>
References: <384543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384543/commits/0868e9ebecc964ab39fc03707707a6a91e47ab8e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 100b5483295cf093358186b43080c4b0dc380591)
---
 .../darwin/apple-source-releases/system_cmds/package.nix      | 4 ++++
 pkgs/os-specific/darwin/apple-source-releases/versions.json   | 4 ++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix
index b7239730e283..38760848d1e8 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix
@@ -59,7 +59,11 @@ let
 
       install -D -t "$out/include/os" \
         '${Libc}/os/assumes.h' \
+        '${Libc}/os/variant_private.h' \
         '${xnu}/libkern/os/base_private.h'
+      substituteInPlace "$out/include/os/variant_private.h" \
+        --replace-fail ', bridgeos(4.0)' "" \
+        --replace-fail ', bridgeos' ""
       touch "$out/include/os/feature_private.h"
 
       install -D -t "$out/include/sys" \
diff --git a/pkgs/os-specific/darwin/apple-source-releases/versions.json b/pkgs/os-specific/darwin/apple-source-releases/versions.json
index 4d8b142d29b0..9488fce386ed 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/versions.json
+++ b/pkgs/os-specific/darwin/apple-source-releases/versions.json
@@ -100,8 +100,8 @@
     "version": "319.0.1"
   },
   "system_cmds": {
-    "hash": "sha256-SZfgMX0znyESzRNNzqyq/FAa9NQeI+5yiBS2xIvsP5g=",
-    "version": "1012"
+    "hash": "sha256-9nNJeVJo4XwGSHh+SJydhVt+I8+Rb5hCsPiFYKQ8/28=",
+    "version": "1012.60.2"
   },
   "text_cmds": {
     "hash": "sha256-76dagwRcAf5fpoyH5FDR5kdCldv6Mgre6aFBzxaCRkg=",
