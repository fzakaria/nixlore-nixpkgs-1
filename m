From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm.fetchDeps: fix use for cross
Date: Thu, 17 Apr 2025 15:53:57 +0000
Message-ID: <399507.patch.c997e5218310@nixpkgs.nixlore.dev>
In-Reply-To: <399507@nixpkgs.nixlore.dev>
References: <399507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399507/commits/c997e52183109cb183356072e89f2dfb2f2b0a39
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 39fcc87a1b57bbb76b7a597347eb5d20cb98fe2b)
---
 pkgs/development/tools/pnpm/generic.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
index d1048a25da42..54f463b1990b 100644
--- a/pkgs/development/tools/pnpm/generic.nix
+++ b/pkgs/development/tools/pnpm/generic.nix
@@ -10,6 +10,7 @@
   withNode ? true,
   version,
   hash,
+  buildPackages,
 }:
 let
   majorVersion = lib.versions.major version;
@@ -70,7 +71,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   passthru =
     let
-      fetchDepsAttrs = callPackages ./fetch-deps { pnpm = finalAttrs.finalPackage; };
+      fetchDepsAttrs = callPackages ./fetch-deps {
+        pnpm = buildPackages."pnpm_${lib.versions.major version}";
+      };
     in
     {
       inherit (fetchDepsAttrs) fetchDeps configHook;
