From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] SDL1: hammering
Date: Tue, 03 Sep 2024 18:21:58 +0000
Message-ID: <339311.patch.83c5ee361caf@nixpkgs.nixlore.dev>
In-Reply-To: <339311@nixpkgs.nixlore.dev>
References: <339311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339311/commits/83c5ee361cafe48101bd9b2f650805947f9503c9
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL1/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/SDL1/package.nix b/pkgs/by-name/sd/SDL1/package.nix
index 449ee6db0afd..705d7fe9b3a1 100644
--- a/pkgs/by-name/sd/SDL1/package.nix
+++ b/pkgs/by-name/sd/SDL1/package.nix
@@ -122,6 +122,8 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  enableParallelBuilding = true;
+
   postInstall = ''
     moveToOutput share/aclocal "$dev"
   '';
@@ -141,8 +143,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = { inherit openglSupport; };
 
-  enableParallelBuilding = true;
-
   meta = {
     homepage = "http://www.libsdl.org/";
     description = "Cross-platform multimedia library";
