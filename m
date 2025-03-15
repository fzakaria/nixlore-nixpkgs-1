From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] hunspell: add wrapper test
Date: Sat, 15 Mar 2025 22:52:59 +0000
Message-ID: <390242.patch.c6768cef4d60@nixpkgs.nixlore.dev>
In-Reply-To: <390242@nixpkgs.nixlore.dev>
References: <390242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390242/commits/c6768cef4d6081e35deeb8b97921d43926dd2daa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1c77fa2a6314a62ce84e46a1494dcf3aaa948a6b)
---
 pkgs/by-name/hu/hunspell/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/hu/hunspell/package.nix b/pkgs/by-name/hu/hunspell/package.nix
index 45b7105a4ef3..5fcef64e8044 100644
--- a/pkgs/by-name/hu/hunspell/package.nix
+++ b/pkgs/by-name/hu/hunspell/package.nix
@@ -2,7 +2,9 @@
   lib,
   stdenv,
   autoreconfHook,
+  callPackage,
   fetchFromGitHub,
+  hunspellDicts,
   ncurses,
   nix-update-script,
   readline,
@@ -59,6 +61,10 @@ stdenv.mkDerivation (finalAttrs: {
     tests = {
       pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
       version = testers.testVersion { package = finalAttrs.finalPackage; };
+      wrapper = callPackage ./wrapper.nix {
+        hunspell = finalAttrs.finalPackage;
+        dicts = [ hunspellDicts.en_US ];
+      };
     };
 
     updateScript = nix-update-script { };
