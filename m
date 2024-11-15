From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] fizz: remove unnecessary CMake flag
Date: Fri, 15 Nov 2024 16:38:07 +0000
Message-ID: <356219.patch.ca280ee51f8c@nixpkgs.nixlore.dev>
In-Reply-To: <356219@nixpkgs.nixlore.dev>
References: <356219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356219/commits/ca280ee51f8c404858fa2778889ec155cb5c2390
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No point silencing these warnings.
---
 pkgs/by-name/fi/fizz/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fi/fizz/package.nix b/pkgs/by-name/fi/fizz/package.nix
index 976a8194a414..a822021cd333 100644
--- a/pkgs/by-name/fi/fizz/package.nix
+++ b/pkgs/by-name/fi/fizz/package.nix
@@ -58,7 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeDir = "../fizz";
 
   cmakeFlags = [
-    "-Wno-dev"
     (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
