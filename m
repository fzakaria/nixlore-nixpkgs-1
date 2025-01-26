From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vaultwarden: 1.32.7 -> 1.33.0
Date: Sun, 26 Jan 2025 01:50:22 +0000
Message-ID: <376866.patch.6ad83917fa45@nixpkgs.nixlore.dev>
In-Reply-To: <376866@nixpkgs.nixlore.dev>
References: <376866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376866/commits/6ad83917fa451567c5f5d9cdfd7ce5f557cc2a2d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dani-garcia/vaultwarden/compare/1.32.7...1.33.0

Changelog: https://github.com/dani-garcia/vaultwarden/releases/tag/1.33.0
(cherry picked from commit c7d980a73eb6a67e9cc1d1ee7f816773419692c3)
---
 pkgs/tools/security/vaultwarden/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/security/vaultwarden/default.nix b/pkgs/tools/security/vaultwarden/default.nix
index a7fe7db23777..deb156a8f9d5 100644
--- a/pkgs/tools/security/vaultwarden/default.nix
+++ b/pkgs/tools/security/vaultwarden/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   callPackage,
-  rustPlatform,
+  rustPackages_1_83,
   fetchFromGitHub,
   nixosTests,
   pkg-config,
@@ -20,19 +20,19 @@ let
   webvault = callPackage ./webvault.nix { };
 in
 
-rustPlatform.buildRustPackage rec {
+rustPackages_1_83.rustPlatform.buildRustPackage rec {
   pname = "vaultwarden";
-  version = "1.32.7";
+  version = "1.33.0";
 
   src = fetchFromGitHub {
     owner = "dani-garcia";
     repo = "vaultwarden";
     rev = version;
-    hash = "sha256-mxZQ1San8zlyvZoBRF9Eb7/mbs374MOgC4baOCFyPoc=";
+    hash = "sha256-2lZfPPHHAoY12cXpkeJnvMab+C3T5O7KdmVpKqRQkgQ=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-OKfu+G+bS72HJDDLhRp9PMji/baBsh7JaYEZgQYdjTw=";
+  cargoHash = "sha256-f+884HV9oopvr/2UfWk0sw2DW2cU3c16F+5vGc6+IL0=";
 
   # used for "Server Installed" version in admin panel
   env.VW_VERSION = version;
