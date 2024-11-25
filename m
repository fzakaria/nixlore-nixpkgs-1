From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperlib: fix darwin build
Date: Mon, 25 Nov 2024 21:20:21 +0000
Message-ID: <359118.patch.16001585a370@nixpkgs.nixlore.dev>
In-Reply-To: <359118@nixpkgs.nixlore.dev>
References: <359118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359118/commits/16001585a370c4a3279e661499d2c934f4dad78d
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paperlib/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/paperlib/package.nix b/pkgs/by-name/pa/paperlib/package.nix
index d39e35be942b..61c7fca9818d 100644
--- a/pkgs/by-name/pa/paperlib/package.nix
+++ b/pkgs/by-name/pa/paperlib/package.nix
@@ -12,7 +12,7 @@ let
     fetchurl
       {
         x86_64-darwin = {
-          url = "https://github.com/Future-Scholars/peperlib/releases/download/release-electron-${version}/Paperlib_${version}.dmg";
+          url = "https://github.com/Future-Scholars/paperlib/releases/download/release-electron-${version}/Paperlib_${version}.dmg";
           hash = "sha256-d9vEFx59K15PO7DJYJQ2fjiagqa8oJLtoawILDF9IKc=";
         };
         x86_64-linux = {
@@ -49,6 +49,8 @@ if stdenv.hostPlatform.isDarwin then
       passthru
       ;
 
+    sourceRoot = ".";
+
     nativeBuildInputs = [ undmg ];
 
     installPhase = ''
