From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nix-forecast: add updateScript
Date: Sat, 04 Jan 2025 07:21:16 +0000
Message-ID: <370798.patch.c6b775300b0f@nixpkgs.nixlore.dev>
In-Reply-To: <370798@nixpkgs.nixlore.dev>
References: <370798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370798/commits/c6b775300b0f637db3e92c768fa294de18e7765c
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3c989f13bbd086d5f2310b62a2d0a91333027592)
---
 pkgs/by-name/ni/nix-forecast/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ni/nix-forecast/package.nix b/pkgs/by-name/ni/nix-forecast/package.nix
index 1d0899a5f3f8..d19e55a54a0d 100644
--- a/pkgs/by-name/ni/nix-forecast/package.nix
+++ b/pkgs/by-name/ni/nix-forecast/package.nix
@@ -4,6 +4,7 @@
   installShellFiles,
   makeBinaryWrapper,
   nix,
+  nix-update-script,
   rustPlatform,
   versionCheckHook,
 }:
@@ -44,6 +45,10 @@ rustPlatform.buildRustPackage rec {
     COMPLETION_DIR = "completions";
   };
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Check the forecast for today's Nix builds";
     homepage = "https://github.com/getchoo/nix-forecast";
