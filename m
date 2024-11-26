From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] darwin.system_cmds: 1012 -> 1012.40.3
Date: Tue, 26 Nov 2024 23:14:39 +0000
Message-ID: <359460.patch.9a8f6bed6fe9@nixpkgs.nixlore.dev>
In-Reply-To: <359460@nixpkgs.nixlore.dev>
References: <359460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359460/commits/9a8f6bed6fe96240d2e8d121320d3f2c18d7d4eb
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/apple-source-releases/system_cmds/package.nix     | 5 +++++
 pkgs/os-specific/darwin/apple-source-releases/versions.json  | 4 ++--
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix
index f4d1b83f8c29..0fddbe02e7e3 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix
@@ -62,9 +62,14 @@ let
 
       install -D -t "$out/include/os" \
         '${Libc}/os/assumes.h' \
+        '${Libc}/os/variant_private.h' \
         '${xnu}/libkern/os/base_private.h'
       touch "$out/include/os/feature_private.h"
 
+      substituteInPlace "$out/include/os/variant_private.h" \
+        --replace-fail 'API_UNAVAILABLE(ios, tvos, watchos, bridgeos)' "" \
+        --replace-fail ', bridgeos(4.0)' ""
+
       install -D -t "$out/include/sys" \
         '${xnu}/bsd/sys/csr.h' \
         '${xnu}/bsd/sys/pgo.h' \
diff --git a/pkgs/os-specific/darwin/apple-source-releases/versions.json b/pkgs/os-specific/darwin/apple-source-releases/versions.json
index c978053cc474..008038ff1572 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/versions.json
+++ b/pkgs/os-specific/darwin/apple-source-releases/versions.json
@@ -100,8 +100,8 @@
     "version": "319.0.1"
   },
   "system_cmds": {
-    "hash": "sha256-SZfgMX0znyESzRNNzqyq/FAa9NQeI+5yiBS2xIvsP5g=",
-    "version": "1012"
+    "hash": "sha256-qMLttGk8ik1TkB1nXbH+HNpkVA7Oai3tS3XuSgMSeH0=",
+    "version": "1012.40.3"
   },
   "text_cmds": {
     "hash": "sha256-76dagwRcAf5fpoyH5FDR5kdCldv6Mgre6aFBzxaCRkg=",
