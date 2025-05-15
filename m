From: "MikeHorn-git" <MikeHornProton@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] wtf: init at 0.5.7
Date: Thu, 15 May 2025 12:24:49 +0000
Message-ID: <407342.patch.0dff8aa6a63f@nixpkgs.nixlore.dev>
In-Reply-To: <407342@nixpkgs.nixlore.dev>
References: <407342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407342/commits/0dff8aa6a63f8b969eaa3e7106b12818a36f2c1f
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wt/wtf/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wt/wtf/package.nix b/pkgs/by-name/wt/wtf/package.nix
index fb1c9a1e5947..18554c46e9f7 100644
--- a/pkgs/by-name/wt/wtf/package.nix
+++ b/pkgs/by-name/wt/wtf/package.nix
@@ -26,13 +26,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "source/src";
 
-  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
+  ];
 
   installPhase = ''
     runHook preInstall
 
     install -Dm755 wtf $out/bin/wtf
-    
+
     runHook postInstall
   '';
 
