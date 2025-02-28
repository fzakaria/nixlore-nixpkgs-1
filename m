From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] nodejs_23: 23.7.0 -> 23.8.0
Date: Fri, 28 Feb 2025 01:56:27 +0000
Message-ID: <385695.patch.d78cc28a7310@nixpkgs.nixlore.dev>
In-Reply-To: <385695@nixpkgs.nixlore.dev>
References: <385695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385695/commits/d78cc28a73103dd281829eb006b7e638e40fc91e
X-GitHub-Login: c4lliope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 36e10e883f13daf62835b3d230aae83434cd62f9)
---
 pkgs/development/web/nodejs/v23.nix | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/nodejs/v23.nix b/pkgs/development/web/nodejs/v23.nix
index c4f537b67672..4de53400ce36 100644
--- a/pkgs/development/web/nodejs/v23.nix
+++ b/pkgs/development/web/nodejs/v23.nix
@@ -14,8 +14,8 @@ let
 in
 buildNodejs {
   inherit enableNpm;
-  version = "23.7.0";
-  sha256 = "8de192ef2fee2ee8a230dd8d0e9aee182ee9c9856ccdb5fd95188abe84f77242";
+  version = "23.8.0";
+  sha256 = "6ec5d54d0e8423fc5986f6efa4f661e8370659818b14f458cdc9d1b9f75d3b88";
   patches = [
     ./configure-emulator.patch
     ./configure-armv6-vfpv2.patch
@@ -56,6 +56,28 @@ buildNodejs {
       hash = "sha256-gmIyiSyNzC3pClL1SM2YicckWM+/2tsbV1xv2S3d5G0=";
       revert = true;
     })
+    (fetchpatch2 {
+      url = "https://github.com/nodejs/node/commit/5669cb03d896130475a1668421264d19054207d1.patch?full_index=1";
+      hash = "sha256-FWJYC5/v9nLyt3jBc6DI2rN0SQv6JABusfYTNEtvtp0=";
+      revert = true;
+    })
+    (fetchpatch2 {
+      url = "https://github.com/nodejs/node/commit/f32054ffde4bf77a041ba22716c6460ee50ced51.patch?full_index=1";
+      hash = "sha256-Z4fjHPNpzuxo4VZ6Cg0vBf+0dT0R5JEcy2JDDWRtrjI=";
+      revert = true;
+      excludes = [ "doc/*" ];
+    })
+    (fetchpatch2 {
+      url = "https://github.com/nodejs/node/commit/d7aacbebd66899f085c1aa835c2ebc4edba71ff9.patch?full_index=1";
+      hash = "sha256-WFuKITD953nKuqOX7x7jgn1GuqY6RCCoj69qIcpROdY=";
+      revert = true;
+      excludes = [ "doc/*" ];
+    })
+    (fetchpatch2 {
+      url = "https://github.com/nodejs/node/commit/7ba05b8065d38ab7d16f217045e0557661e00d4a.patch?full_index=1";
+      hash = "sha256-BaEwd1WHHNZXn6GK/UlyVMn1CnTyjYD8OYzldwrakSk=";
+      revert = true;
+    })
     # test-icu-env is failing without the reverts
     (fetchpatch2 {
       url = "https://github.com/nodejs/node/commit/869d0cbca3b0b5e594b3254869a34d549664e089.patch?full_index=1";
