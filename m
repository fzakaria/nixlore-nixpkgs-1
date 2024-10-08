From: "Cassie Cheung" <me@soopy.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] writefreely: format with nixfmt
Date: Tue, 08 Oct 2024 10:26:36 +0000
Message-ID: <347269.patch.85848e7d8bae@nixpkgs.nixlore.dev>
In-Reply-To: <347269@nixpkgs.nixlore.dev>
References: <347269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347269/commits/85848e7d8bae32e63d13eb02abca687d12a10cf3
X-GitHub-Login: soopyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wr/writefreely/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wr/writefreely/package.nix b/pkgs/by-name/wr/writefreely/package.nix
index 55d4431a6215..f952481f828d 100644
--- a/pkgs/by-name/wr/writefreely/package.nix
+++ b/pkgs/by-name/wr/writefreely/package.nix
@@ -1,4 +1,9 @@
-{ lib, buildGoModule, fetchFromGitHub, nixosTests }:
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
 
 buildGoModule rec {
   pname = "writefreely";
@@ -13,13 +18,19 @@ buildGoModule rec {
 
   vendorHash = "sha256-HmEh8WmKbdAimvzsAiaXcqSXoU1DJx06+s1EH1JZmwo=";
 
-  ldflags = [ "-s" "-w" "-X github.com/writefreely/writefreely.softwareVer=${version}" ];
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/writefreely/writefreely.softwareVer=${version}"
+  ];
 
   tags = [ "sqlite" ];
 
   subPackages = [ "cmd/writefreely" ];
 
-  passthru.tests = { inherit (nixosTests) writefreely; };
+  passthru.tests = {
+    inherit (nixosTests) writefreely;
+  };
 
   meta = with lib; {
     description = "Build a digital writing community";
