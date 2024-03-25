From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/19] avidemux: Use genericBuild or runPhase to run phases manually
Date: Mon, 25 Mar 2024 23:26:29 +0000
Message-ID: <299045.patch.92a03a18fb21@nixpkgs.nixlore.dev>
In-Reply-To: <299045@nixpkgs.nixlore.dev>
References: <299045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299045/commits/92a03a18fb214670a2ca1520f3344b525c9045e2
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use canonical toools from setup.sh. Don't assume if a phase is a Bash
function or a Bash variable.
---
 pkgs/applications/video/avidemux/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/avidemux/default.nix b/pkgs/applications/video/avidemux/default.nix
index c2b6d5be7325..2a118ebd4774 100644
--- a/pkgs/applications/video/avidemux/default.nix
+++ b/pkgs/applications/video/avidemux/default.nix
@@ -73,9 +73,8 @@ stdenv.mkDerivation rec {
     wrapQtApp = wrapWith "wrapQtApp";
     wrapProgram = wrapWith "wrapProgram";
   in ''
-    unpackPhase
-    cd "$sourceRoot"
-    patchPhase
+    # Unpack and patch
+    phases="''${prePhases[*]-} unpackPhase patchPhase" genericBuild
 
     ${stdenv.shell} bootStrap.bash \
       --with-core \
@@ -100,7 +99,7 @@ stdenv.mkDerivation rec {
       mv ''${!outputLib}/lib64 ''${!outputLib}/lib
       ln -s lib ''${!outputLib}/lib64
     fi
-    fixupPhase
+    runPhase fixupPhase
   '';
 
   meta = with lib; {
