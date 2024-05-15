From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] upsun: add test
Date: Wed, 15 May 2024 08:29:53 +0000
Message-ID: <311884.patch.6ef43c9256cc@nixpkgs.nixlore.dev>
In-Reply-To: <311884@nixpkgs.nixlore.dev>
References: <311884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311884/commits/6ef43c9256cc974f75bd0b7d5176dda2f5e68c0f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upsun/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/up/upsun/package.nix b/pkgs/by-name/up/upsun/package.nix
index 35fcf03eb967..d3c1df3cad14 100644
--- a/pkgs/by-name/up/upsun/package.nix
+++ b/pkgs/by-name/up/upsun/package.nix
@@ -2,6 +2,8 @@
   stdenvNoCC,
   lib,
   fetchurl,
+  testers,
+  upsun
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -42,6 +44,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru = {
+    tests.version = testers.testVersion {
+      inherit (finalAttrs) version;
+      package = upsun;
+    };
+  };
+
   meta = {
     homepage = "https://github.com/platformsh/cli";
     description = "The unified tool for managing your Upsun services from the command line";
