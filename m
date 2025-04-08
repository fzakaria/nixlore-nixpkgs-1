From: "bricked" <git@bricked.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librewolf: add release attribute
Date: Tue, 08 Apr 2025 22:21:25 +0000
Message-ID: <397228.patch.d1e73f9c133f@nixpkgs.nixlore.dev>
In-Reply-To: <397228@nixpkgs.nixlore.dev>
References: <397228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397228/commits/d1e73f9c133f5b7641d4dea4945c901851c35526
X-GitHub-Login: bricked-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the `release` passthru to expose the upstream Firefox version. See
https://github.com/nix-community/home-manager/issues/6758#issuecomment-2781465236.
---
 pkgs/applications/networking/browsers/librewolf/librewolf.nix | 4 ++--
 pkgs/applications/networking/browsers/librewolf/src.nix       | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/librewolf/librewolf.nix b/pkgs/applications/networking/browsers/librewolf/librewolf.nix
index a87745795204..c9dfff75dd6d 100644
--- a/pkgs/applications/networking/browsers/librewolf/librewolf.nix
+++ b/pkgs/applications/networking/browsers/librewolf/librewolf.nix
@@ -4,7 +4,7 @@ let
 in
 rec {
 
-  inherit (src) packageVersion firefox source;
+  inherit (src) packageVersion firefox release source;
 
   extraPatches = [ "${source}/patches/pref-pane/pref-pane-small.patch" ];
 
@@ -50,6 +50,6 @@ rec {
     librewolf = {
       inherit src extraPatches;
     };
-    inherit extraPrefsFiles extraPoliciesFiles;
+    inherit extraPrefsFiles extraPoliciesFiles release;
   };
 }
diff --git a/pkgs/applications/networking/browsers/librewolf/src.nix b/pkgs/applications/networking/browsers/librewolf/src.nix
index da05c980e09b..8e5d89723e7b 100644
--- a/pkgs/applications/networking/browsers/librewolf/src.nix
+++ b/pkgs/applications/networking/browsers/librewolf/src.nix
@@ -17,6 +17,7 @@ in
       fetchSubmodules = true;
     }
   );
+  release = src.firefox.version;
   firefox = fetchurl (
     src.firefox
     // {
