From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_23: 23.8.0 -> 23.9.0
Date: Fri, 28 Feb 2025 10:57:47 +0000
Message-ID: <385767.patch.930b8b90c9f4@nixpkgs.nixlore.dev>
In-Reply-To: <385767@nixpkgs.nixlore.dev>
References: <385767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385767/commits/930b8b90c9f48019eaaabe483d1fefd4929ab946
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 84442eb8856e8539bfc0f40a37e2262e922a3f76)
---
 pkgs/development/web/nodejs/v23.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v23.nix b/pkgs/development/web/nodejs/v23.nix
index 4de53400ce36..9d139332a538 100644
--- a/pkgs/development/web/nodejs/v23.nix
+++ b/pkgs/development/web/nodejs/v23.nix
@@ -14,8 +14,8 @@ let
 in
 buildNodejs {
   inherit enableNpm;
-  version = "23.8.0";
-  sha256 = "6ec5d54d0e8423fc5986f6efa4f661e8370659818b14f458cdc9d1b9f75d3b88";
+  version = "23.9.0";
+  sha256 = "c6b420bedbb049a6538c33af28abaf89011ccc879f0f0f81791675263c238f97";
   patches = [
     ./configure-emulator.patch
     ./configure-armv6-vfpv2.patch
@@ -78,6 +78,12 @@ buildNodejs {
       hash = "sha256-BaEwd1WHHNZXn6GK/UlyVMn1CnTyjYD8OYzldwrakSk=";
       revert = true;
     })
+    (fetchpatch2 {
+      url = "https://github.com/nodejs/node/commit/e027791c6d09c1c5e6640d2944ee3a9ac3fe246c.patch?full_index=1";
+      hash = "sha256-sqvIa1rTfpIKD9kattiyGts83qB+L6Bx1Wt4wbPmb7o=";
+      revert = true;
+      excludes = [ "doc/*" ];
+    })
     # test-icu-env is failing without the reverts
     (fetchpatch2 {
       url = "https://github.com/nodejs/node/commit/869d0cbca3b0b5e594b3254869a34d549664e089.patch?full_index=1";
