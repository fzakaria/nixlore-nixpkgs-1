From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brogue: fix build
Date: Thu, 01 May 2025 19:29:55 +0000
Message-ID: <403407.patch.c846a4c531b4@nixpkgs.nixlore.dev>
In-Reply-To: <403407@nixpkgs.nixlore.dev>
References: <403407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403407/commits/c846a4c531b4b3c56b8426589b19359439cf3519
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brogue/fix-compilation.diff | 38 +++++++++++++++++++++
 pkgs/by-name/br/brogue/package.nix          |  8 +++--
 2 files changed, 44 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/br/brogue/fix-compilation.diff

diff --git a/pkgs/by-name/br/brogue/fix-compilation.diff b/pkgs/by-name/br/brogue/fix-compilation.diff
new file mode 100644
index 000000000000..e68f6fcafcc1
--- /dev/null
+++ b/pkgs/by-name/br/brogue/fix-compilation.diff
@@ -0,0 +1,38 @@
+diff --git a/src/brogue/Architect.c b/src/brogue/Architect.c
+index abe5acf..b38291d 100755
+--- a/src/brogue/Architect.c
++++ b/src/brogue/Architect.c
+@@ -1676,7 +1676,7 @@ void addMachines() {
+     // Add the amulet holder if it's depth 26:
+     if (rogue.depthLevel == AMULET_LEVEL) {
+         for (failsafe = 50; failsafe; failsafe--) {
+-            if (buildAMachine(MT_AMULET_AREA, -1, -1, NULL, NULL, NULL, NULL)) {
++            if (buildAMachine(MT_AMULET_AREA, -1, -1, 0L, NULL, NULL, NULL)) {
+                 break;
+             }
+         }
+diff --git a/src/brogue/RogueMain.c b/src/brogue/RogueMain.c
+index 49b08b9..3666963 100755
+--- a/src/brogue/RogueMain.c
++++ b/src/brogue/RogueMain.c
+@@ -880,7 +880,7 @@ void startLevel(short oldLevelNumber, short stairDirection) {
+             getQualifyingPathLocNear(&loc[0], &loc[1],
+                                      player.xLoc, player.yLoc,
+                                      true,
+-                                     T_DIVIDES_LEVEL, NULL,
++                                     T_DIVIDES_LEVEL, 0L,
+                                      T_PATHING_BLOCKER, (HAS_MONSTER | HAS_ITEM | HAS_STAIRS | IS_IN_MACHINE),
+                                      false);
+         }
+diff --git a/src/platform/platformdependent.c b/src/platform/platformdependent.c
+index 635a738..e725513 100644
+--- a/src/platform/platformdependent.c
++++ b/src/platform/platformdependent.c
+@@ -21,6 +21,7 @@
+  *  along with Brogue.  If not, see <http://www.gnu.org/licenses/>.
+  */
+ 
++#include <ctype.h>
+ #include <stdio.h>
+ #include <string.h>
+ #include <time.h>
diff --git a/pkgs/by-name/br/brogue/package.nix b/pkgs/by-name/br/brogue/package.nix
index c450b7c0ab5f..f3891abbd5ef 100644
--- a/pkgs/by-name/br/brogue/package.nix
+++ b/pkgs/by-name/br/brogue/package.nix
@@ -14,9 +14,11 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.7.5";
 
   src = fetchurl {
-    url = "https://sites.google.com/site/broguegame/brogue-${finalAttrs.version}-linux-amd64.tbz2";
-    sha256 = "0i042zb3axjf0cpgpdh8hvfn66dbfizidyvw0iymjk2n760z2kx7";
+    url = "https://drive.google.com/uc?export=download&id=1ED_2nPubP-P0e_PHKYVzZF42M1Y9pUb4";
+    hash = "sha256-p0/xgTlWTFl9BHz7Fn90qxlj3YYItvsuA052NdYXBEQ=";
+    name = "brogue.tbz2";
   };
+
   patches = [
     # Pull upstream fix for -fno-common toolchains:
     #  https://github.com/tmewett/BrogueCE/pull/63
@@ -25,6 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/tmewett/BrogueCE/commit/2c7ed0c48d9efd06bf0a2589ba967c0a22a8fa87.patch";
       sha256 = "19lr2fa25dh79klm4f4kqyyqq7w5xmw9z0fvylkcckqvcv7dwhp3";
     })
+    # error: passing argument 4 of 'buildAMachine' makes integer from pointer without a cast []
+    ./fix-compilation.diff
   ];
 
   prePatch = ''
