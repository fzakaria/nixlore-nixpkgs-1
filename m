From: "secufoe" <135814375+secufoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] botan: fix static build
Date: Thu, 08 May 2025 14:36:15 +0000
Message-ID: <405270.patch.c5169e932d8c@nixpkgs.nixlore.dev>
In-Reply-To: <405270@nixpkgs.nixlore.dev>
References: <405270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405270/commits/c5169e932d8c88b8adec7fcb0706f8638f31d9ca
X-GitHub-Login: secufoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/botan/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/botan/default.nix b/pkgs/development/libraries/botan/default.nix
index 3a380d01e3b1..60faf077e535 100644
--- a/pkgs/development/libraries/botan/default.nix
+++ b/pkgs/development/libraries/botan/default.nix
@@ -75,10 +75,12 @@ let
         ];
 
       buildTargets =
-        [ "cli" ]
-        ++ lib.optionals finalAttrs.finalPackage.doCheck [ "tests" ]
+        lib.optionals finalAttrs.finalPackage.doCheck [ "tests" ]
         ++ lib.optionals static [ "static" ]
-        ++ lib.optionals (!static) [ "shared" ];
+        ++ lib.optionals (!static) [
+          "cli"
+          "shared"
+        ];
 
       botanConfigureFlags =
         [
@@ -131,7 +133,7 @@ let
         ln -s botan-*.pc botan.pc || true
       '';
 
-      doCheck = true;
+      doCheck = !static;
 
       meta = with lib; {
         description = "Cryptographic algorithms library";
