From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-ce: remove custom `curl` override
Date: Wed, 04 Sep 2024 19:53:14 +0000
Message-ID: <339615.patch.5ffe217cd9b3@nixpkgs.nixlore.dev>
In-Reply-To: <339615@nixpkgs.nixlore.dev>
References: <339615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339615/commits/5ffe217cd9b3834cdd916720723d2a28be6cae50
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3a41bcd617109a6161d702f7458d4a508a499a5a)
---
 pkgs/by-name/mo/mongodb-ce/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/mo/mongodb-ce/package.nix b/pkgs/by-name/mo/mongodb-ce/package.nix
index ba527df39564..d3dc490bdcfe 100644
--- a/pkgs/by-name/mo/mongodb-ce/package.nix
+++ b/pkgs/by-name/mo/mongodb-ce/package.nix
@@ -49,11 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   dontStrip = true;
 
   buildInputs = [
-    # Remove this after https://github.com/NixOS/nixpkgs/pull/336712
-    # has landed in `nixpkgs-unstable`
-    (curl.overrideAttrs (old: {
-      configureFlags = old.configureFlags ++ [ "--enable-versioned-symbols" ];
-    })).dev
+    curl.dev
     openssl.dev
     stdenv.cc.cc.lib
   ];
