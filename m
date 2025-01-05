From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] qt6.qtquick3dphysics: remove obsolete aligned allocation workaround
Date: Sun, 05 Jan 2025 03:48:36 +0000
Message-ID: <371054.patch.1114f4f7d6aa@nixpkgs.nixlore.dev>
In-Reply-To: <371054@nixpkgs.nixlore.dev>
References: <371054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371054/commits/1114f4f7d6aa523158a9253c9a6adde3268e38f1
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/modules/qtquick3dphysics.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtquick3dphysics.nix b/pkgs/development/libraries/qt-6/modules/qtquick3dphysics.nix
index 6c74677b337c..b49c286f9df0 100644
--- a/pkgs/development/libraries/qt-6/modules/qtquick3dphysics.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtquick3dphysics.nix
@@ -12,8 +12,5 @@ qtModule {
     qtbase
     qtquick3d
   ];
-  env.NIX_CFLAGS_COMPILE = lib.optionalString (
-    stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64
-  ) "-faligned-allocation";
   meta.mainProgram = "cooker";
 }
