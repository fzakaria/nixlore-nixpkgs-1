From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] boringssl: use runPhase to run a phase manullay
Date: Mon, 25 Mar 2024 23:26:34 +0000
Message-ID: <299045.patch.b446a7ba2f1c@nixpkgs.nixlore.dev>
In-Reply-To: <299045@nixpkgs.nixlore.dev>
References: <299045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299045/commits/b446a7ba2f1c9ab5827904dc0044784d065af144
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/boringssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/boringssl/default.nix b/pkgs/development/libraries/boringssl/default.nix
index fadf478e037f..300e1d7a46ce 100644
--- a/pkgs/development/libraries/boringssl/default.nix
+++ b/pkgs/development/libraries/boringssl/default.nix
@@ -26,7 +26,7 @@ buildGoModule {
   # hack to get both go and cmake configure phase
   # (if we use postConfigure then cmake will loop runHook postConfigure)
   preBuild = ''
-    cmakeConfigurePhase
+    configurePhase=cmakeConfigurePhase runPhase configurePhase
   '' + lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
     export GOARCH=$(go env GOHOSTARCH)
   '';
@@ -37,7 +37,7 @@ buildGoModule {
   ]);
 
   buildPhase = ''
-    ninjaBuildPhase
+    buildPhase=ninjaBuildPhase runPhase buildPhase
   '';
 
   # CMAKE_OSX_ARCHITECTURES is set to x86_64 by Nix, but it confuses boringssl on aarch64-linux.
