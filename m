From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] musescore: add qtwayland only on Linux - where it is supported
Date: Thu, 05 Sep 2024 20:11:35 +0000
Message-ID: <339895.patch.e4e48d0b7ce2@nixpkgs.nixlore.dev>
In-Reply-To: <339895@nixpkgs.nixlore.dev>
References: <339895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339895/commits/e4e48d0b7ce20baa319a2a974335aa514df7a1de
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/musescore/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/musescore/default.nix b/pkgs/applications/audio/musescore/default.nix
index e87619a88607..c5a17ba57061 100644
--- a/pkgs/applications/audio/musescore/default.nix
+++ b/pkgs/applications/audio/musescore/default.nix
@@ -120,12 +120,12 @@ in stdenv'.mkDerivation (finalAttrs: {
     qtbase
     qtdeclarative
     qt5compat
-    qtwayland
     qtsvg
     qtscxml
     qtnetworkauth
   ] ++ lib.optionals stdenv.isLinux [
     alsa-lib
+    qtwayland
   ];
 
   postInstall = ''
