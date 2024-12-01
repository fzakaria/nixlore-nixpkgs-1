From: "Daniel Coonce" <1077480+coonce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] jellyseerr: pin nodejs_20
Date: Sun, 01 Dec 2024 19:22:28 +0000
Message-ID: <360844.patch.25569750ccc0@nixpkgs.nixlore.dev>
In-Reply-To: <360844@nixpkgs.nixlore.dev>
References: <360844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360844/commits/25569750ccc0c692128e667a77585d6d27ff7e57
X-GitHub-Login: coonce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyseerr/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/je/jellyseerr/package.nix b/pkgs/by-name/je/jellyseerr/package.nix
index 10ced98b0050..58e6507f0513 100644
--- a/pkgs/by-name/je/jellyseerr/package.nix
+++ b/pkgs/by-name/je/jellyseerr/package.nix
@@ -4,12 +4,16 @@
   fetchFromGitHub,
   stdenv,
   makeWrapper,
-  nodejs,
+  nodejs_20,
   python3,
   sqlite,
   nix-update-script,
 }:
 
+let
+  nodejs = nodejs_20;
+  pnpm = pnpm_9.override { inherit nodejs; };
+in
 stdenv.mkDerivation rec {
   pname = "jellyseerr";
   version = "2.1.0";
@@ -21,7 +25,7 @@ stdenv.mkDerivation rec {
     hash = "sha256-5kaeqhjUy9Lgx4/uFcGRlAo+ROEOdTWc2m49rq8R8Hs=";
   };
 
-  pnpmDeps = pnpm_9.fetchDeps {
+  pnpmDeps = pnpm.fetchDeps {
     inherit pname version src;
     hash = "sha256-xu6DeaBArQmnqEnIgjc1DTZujQebSkjuai9tMHeQWCk=";
   };
@@ -32,7 +36,7 @@ stdenv.mkDerivation rec {
     python3
     nodejs
     makeWrapper
-    pnpm_9.configHook
+    pnpm.configHook
   ];
 
   preBuild = ''
