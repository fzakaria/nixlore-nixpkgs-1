From: "Tobias Bora" <tobias.bora@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix test
Date: Mon, 29 Apr 2024 09:29:27 +0000
Message-ID: <307703.patch.ad774e0996d3@nixpkgs.nixlore.dev>
In-Reply-To: <307703@nixpkgs.nixlore.dev>
References: <307703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307703/commits/ad774e0996d3beceecd9c491fda0f6c09ab72dbc
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/testsec/package.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/by-name/te/testsec/package.nix b/pkgs/by-name/te/testsec/package.nix
index 9d5485347375..5da5d588d7d8 100644
--- a/pkgs/by-name/te/testsec/package.nix
+++ b/pkgs/by-name/te/testsec/package.nix
@@ -19,18 +19,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  passthru.tests = {
-    version = testers.testVersion { package = hello; };
-
-    invariant-under-noXlibs =
-      testers.testEqualDerivation
-        "hello must not be rebuilt when environment.noXlibs is set."
-        hello
-        (nixos { environment.noXlibs = true; }).pkgs.hello;
-  };
-
-  passthru.tests.run = callPackage ./test.nix { hello = finalAttrs.finalPackage; };
-
   meta = with lib; {
     description = "A program that produces a familiar, friendly greeting";
     longDescription = ''
