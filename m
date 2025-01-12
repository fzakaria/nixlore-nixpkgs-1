From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lvm2: add a test for buildsFHSEnv compatibility
Date: Sun, 12 Jan 2025 21:22:14 +0000
Message-ID: <373288.patch.df2cf0d18e8f@nixpkgs.nixlore.dev>
In-Reply-To: <373288@nixpkgs.nixlore.dev>
References: <373288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373288/commits/df2cf0d18e8f93024731ca377fd65378e6a42d86
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checks https://github.com/NixOS/nixpkgs/issues/369732 regressions
---
 pkgs/os-specific/linux/lvm2/common.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/os-specific/linux/lvm2/common.nix b/pkgs/os-specific/linux/lvm2/common.nix
index a4774e6c3362..9da06cc09236 100644
--- a/pkgs/os-specific/linux/lvm2/common.nix
+++ b/pkgs/os-specific/linux/lvm2/common.nix
@@ -24,6 +24,7 @@
   enableMultipath ? false,
   multipath-tools,
   nixosTests,
+  buildFHSEnv,
   recurseIntoAttrs,
 }:
 
@@ -183,6 +184,12 @@ stdenv.mkDerivation rec {
   passthru.tests = {
     installer = nixosTests.installer.lvm;
     lvm2 = recurseIntoAttrs nixosTests.lvm2;
+
+    # https://github.com/NixOS/nixpkgs/issues/369732
+    lvm2-fhs-env = buildFHSEnv {
+      name = "lvm2-fhs-env-test";
+      targetPkgs = p: [ p.lvm2 ];
+    };
   };
 
   meta = with lib; {
