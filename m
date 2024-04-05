From: "Giel van Schijndel" <giel@mortis.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] factorio: display useful help message instead of leaving the user guessing
Date: Fri, 05 Apr 2024 11:34:30 +0000
Message-ID: <301816.patch.00baacf5ce90@nixpkgs.nixlore.dev>
In-Reply-To: <301816@nixpkgs.nixlore.dev>
References: <301816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301816/commits/00baacf5ce9003d87b5ec910a8aa69500d761491
X-GitHub-Login: muggenhor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically display the *actual* releaseType and version that they have
to fetch manually instead of expecting them to derive this information
from the full path of the derivation that just failed to build.
---
 pkgs/games/factorio/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
index d5190aa1d945..dbad8e8ae3f7 100644
--- a/pkgs/games/factorio/default.nix
+++ b/pkgs/games/factorio/default.nix
@@ -37,7 +37,7 @@ let
 
   mods = args.mods or [ ];
 
-  helpMsg = ''
+  helpMsg = version: ''
 
     ===FETCH FAILED===
     Please ensure you have set the username and token with config.nix, or
@@ -62,8 +62,8 @@ let
     download the release through https://factorio.com/download , then add it to
     the store using e.g.:
 
-      releaseType=alpha
-      version=0.17.74
+      releaseType=${releaseType}
+      version=${version}
       nix-prefetch-url file://\''$HOME/Downloads/factorio_\''${releaseType}_x64_\''${version}.tar.xz --name factorio_\''${releaseType}_x64-\''${version}.tar.xz
 
     Note the ultimate "_" is replaced with "-" in the --name arg!
@@ -129,7 +129,7 @@ let
               '';
             failureHook = ''
               cat <<EOF
-              ${helpMsg}
+              ${helpMsg version}
               EOF
             '';
           }));
