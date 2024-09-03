From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-direnv: Use nix from $PATH
Date: Tue, 03 Sep 2024 17:22:39 +0000
Message-ID: <339295.patch.f511a20bc062@nixpkgs.nixlore.dev>
In-Reply-To: <339295@nixpkgs.nixlore.dev>
References: <339295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339295/commits/f511a20bc062ec34c91a9964eeb39710423a6e19
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-direnv/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nix-direnv/package.nix b/pkgs/by-name/ni/nix-direnv/package.nix
index 214c603ee2de..f77c7c672b9b 100644
--- a/pkgs/by-name/ni/nix-direnv/package.nix
+++ b/pkgs/by-name/ni/nix-direnv/package.nix
@@ -1,4 +1,4 @@
-{ resholve, lib, coreutils, direnv, nix, fetchFromGitHub }:
+{ resholve, lib, coreutils, direnv, fetchFromGitHub }:
 
 # resholve does not yet support `finalAttrs` call pattern hence `rec`
 # https://github.com/abathur/resholve/issues/107
@@ -28,7 +28,7 @@ resholve.mkDerivation rec {
     default = {
       scripts = [ "share/nix-direnv/direnvrc" ];
       interpreter = "none";
-      inputs = [ coreutils nix ];
+      inputs = [ coreutils ];
       fake = {
         builtin = [
           "PATH_add"
@@ -42,6 +42,10 @@ resholve.mkDerivation rec {
           # not really a function - this is in an else branch for macOS/homebrew that
           # cannot be reached when built with nix
           "shasum"
+          # Use the `nix` executable from the user's environment; the user
+          # might not have stable Nix installed and might be depending on
+          # features, settings etc. that stable Nix doesn't support.
+          "nix"
         ];
       };
       keep = {
@@ -50,7 +54,6 @@ resholve.mkDerivation rec {
       };
       execer = [
         "cannot:${direnv}/bin/direnv"
-        "cannot:${nix}/bin/nix"
       ];
     };
   };
