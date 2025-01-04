From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nix-forecast: add updateScript
Date: Sat, 04 Jan 2025 05:23:39 +0000
Message-ID: <370794.patch.3c989f13bbd0@nixpkgs.nixlore.dev>
In-Reply-To: <370794@nixpkgs.nixlore.dev>
References: <370794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370794/commits/3c989f13bbd086d5f2310b62a2d0a91333027592
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-forecast/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ni/nix-forecast/package.nix b/pkgs/by-name/ni/nix-forecast/package.nix
index 06900abcab1e..6e2169b70e04 100644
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
