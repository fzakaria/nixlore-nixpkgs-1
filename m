From: "MikeHorn-git" <123373126+MikeHorn-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Update pkgs/by-name/wt/wtf/package.nix
Date: Thu, 15 May 2025 12:24:48 +0000
Message-ID: <407342.patch.5a21e9d81b17@nixpkgs.nixlore.dev>
In-Reply-To: <407342@nixpkgs.nixlore.dev>
References: <407342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407342/commits/5a21e9d81b1723e9df8033529c5c2eeee37cf33c
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/wt/wtf/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/wt/wtf/package.nix b/pkgs/by-name/wt/wtf/package.nix
index 8b9428a3907c..fb1c9a1e5947 100644
--- a/pkgs/by-name/wt/wtf/package.nix
+++ b/pkgs/by-name/wt/wtf/package.nix
@@ -29,7 +29,11 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
 
   installPhase = ''
+    runHook preInstall
+
     install -Dm755 wtf $out/bin/wtf
+    
+    runHook postInstall
   '';
 
   meta = {
