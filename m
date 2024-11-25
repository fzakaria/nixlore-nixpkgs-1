From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/29] fsautocomplete: add version test
Date: Mon, 25 Nov 2024 16:14:59 +0000
Message-ID: <359035.patch.2aa2765136e5@nixpkgs.nixlore.dev>
In-Reply-To: <359035@nixpkgs.nixlore.dev>
References: <359035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359035/commits/2aa2765136e5d18f365fdff5c5a86f7098aa63ba
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ca2a33dfba1674e8f4278b24e78e16eea29c49b5)
---
 pkgs/by-name/fs/fsautocomplete/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fs/fsautocomplete/package.nix b/pkgs/by-name/fs/fsautocomplete/package.nix
index 3452859e291c..b3560f9ab7ed 100644
--- a/pkgs/by-name/fs/fsautocomplete/package.nix
+++ b/pkgs/by-name/fs/fsautocomplete/package.nix
@@ -4,9 +4,10 @@
   fetchFromGitHub,
   fetchpatch,
   dotnetCorePackages,
+  testers,
 }:
 
-buildDotnetModule rec {
+buildDotnetModule (finalAttrs: rec {
   pname = "fsautocomplete";
   version = "0.73.2";
 
@@ -47,6 +48,8 @@ buildDotnetModule rec {
 
   useDotnetFromEnv = true;
 
+  passthru.tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
+
   meta = with lib; {
     description = "FsAutoComplete project (FSAC) provides a backend service for rich editing or intellisense features for editors";
     mainProgram = "fsautocomplete";
@@ -59,4 +62,4 @@ buildDotnetModule rec {
       mdarocha
     ];
   };
-}
+})
