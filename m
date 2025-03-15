From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] hunspell: add version test
Date: Sat, 15 Mar 2025 22:52:54 +0000
Message-ID: <390242.patch.634aa190adfa@nixpkgs.nixlore.dev>
In-Reply-To: <390242@nixpkgs.nixlore.dev>
References: <390242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390242/commits/634aa190adfac70070ea719be52924f48a2360d7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 26700cbc70fcc98eb90265da83850cb7ba153d11)
---
 pkgs/development/libraries/hunspell/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/hunspell/default.nix b/pkgs/development/libraries/hunspell/default.nix
index b061cc85031b..004db544daa4 100644
--- a/pkgs/development/libraries/hunspell/default.nix
+++ b/pkgs/development/libraries/hunspell/default.nix
@@ -57,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     tests = {
       pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+      version = testers.testVersion { package = finalAttrs.finalPackage; };
     };
   };
 
