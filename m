From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] hunspell: add wrapper test
Date: Wed, 12 Jun 2024 04:42:29 +0000
Message-ID: <319218.patch.1c77fa2a6314@nixpkgs.nixlore.dev>
In-Reply-To: <319218@nixpkgs.nixlore.dev>
References: <319218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319218/commits/1c77fa2a6314a62ce84e46a1494dcf3aaa948a6b
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
