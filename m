From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] fizz: condition shared libraries on platform setting
Date: Mon, 18 Nov 2024 08:25:02 +0000
Message-ID: <356895.patch.dd004b4e2945@nixpkgs.nixlore.dev>
In-Reply-To: <356895@nixpkgs.nixlore.dev>
References: <356895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356895/commits/dd004b4e2945806337a48e36808f4817b24dbe8c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 136740dec662e1bc4e9560393fa568c3f9450b53)
---
 pkgs/by-name/fi/fizz/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fi/fizz/package.nix b/pkgs/by-name/fi/fizz/package.nix
index c4024eedc82b..d7373cc1e178 100644
--- a/pkgs/by-name/fi/fizz/package.nix
+++ b/pkgs/by-name/fi/fizz/package.nix
@@ -62,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeDir = "../fizz";
 
   cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
     (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
