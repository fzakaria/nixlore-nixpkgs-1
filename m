From: "Bruno Bigras" <bigras.bruno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veilid: add a version passthru.tests
Date: Thu, 22 Aug 2024 18:36:21 +0000
Message-ID: <336592.patch.6acda483ec08@nixpkgs.nixlore.dev>
In-Reply-To: <336592@nixpkgs.nixlore.dev>
References: <336592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336592/commits/6acda483ec088d42d5b1d86563a5fea9d28f1ff4
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/veilid/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/networking/veilid/default.nix b/pkgs/tools/networking/veilid/default.nix
index a6bc86f4aed4..38ef0cd2810c 100644
--- a/pkgs/tools/networking/veilid/default.nix
+++ b/pkgs/tools/networking/veilid/default.nix
@@ -7,6 +7,8 @@
 , protobuf
 , capnproto
 , cmake
+, testers
+, veilid
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -52,6 +54,12 @@ rustPlatform.buildRustPackage rec {
     moveToOutput "lib" "$lib"
   '';
 
+  passthru.tests = {
+    veilid-version = testers.testVersion {
+      package = veilid;
+    };
+  };
+
   meta = with lib; {
     description = "Open-source, peer-to-peer, mobile-first, networked application framework";
     homepage = "https://veilid.com";
