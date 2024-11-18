From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nix-init: add passthru.tests.version
Date: Mon, 18 Nov 2024 15:14:40 +0000
Message-ID: <356985.patch.26cea2436d94@nixpkgs.nixlore.dev>
In-Reply-To: <356985@nixpkgs.nixlore.dev>
References: <356985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356985/commits/26cea2436d940e4cda749ccf1e05e53ac8285e9c
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-init/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ni/nix-init/package.nix b/pkgs/by-name/ni/nix-init/package.nix
index 83deac9e230b..510fa3c47c2e 100644
--- a/pkgs/by-name/ni/nix-init/package.nix
+++ b/pkgs/by-name/ni/nix-init/package.nix
@@ -16,6 +16,8 @@
   spdx-license-list-data,
   nix,
   nurl,
+  testers,
+  nix-init,
 }:
 
 let
@@ -92,6 +94,10 @@ rustPlatform.buildRustPackage rec {
     ZSTD_SYS_USE_PKG_CONFIG = true;
   };
 
+  passthru.tests.version = testers.testVersion {
+    package = nix-init;
+  };
+
   meta = with lib; {
     description = "Command line tool to generate Nix packages from URLs";
     mainProgram = "nix-init";
