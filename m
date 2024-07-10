From: "Zebreus" <zebreus@zebre.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] Add missing dependency to buildDenoApplication
Date: Wed, 10 Jul 2024 02:53:52 +0000
Message-ID: <326003.patch.39816c719637@nixpkgs.nixlore.dev>
In-Reply-To: <326003@nixpkgs.nixlore.dev>
References: <326003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326003/commits/39816c71963760e42d5ddff0b410d4bc7c0c94f1
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/deno/buildDenoApplication.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/deno/buildDenoApplication.nix b/pkgs/build-support/deno/buildDenoApplication.nix
index 01bea37dc06c..ce3e1da6046c 100644
--- a/pkgs/build-support/deno/buildDenoApplication.nix
+++ b/pkgs/build-support/deno/buildDenoApplication.nix
@@ -9,6 +9,7 @@
   stdenv,
   fetchurl,
   deno,
+  jq,
 }@topLevelArgs:
 {
   # Name of the package
@@ -278,7 +279,10 @@ stdenvNoCC.mkDerivation (
     args
     // {
       nativeBuildInputs =
-        [ deno ]
+        [
+          deno
+          jq
+        ]
         ++ (
           if compile then
             [
