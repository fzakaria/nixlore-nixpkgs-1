From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] got: fix build on x86_64-darwin
Date: Fri, 12 Jul 2024 16:30:17 +0000
Message-ID: <326598.patch.2b71767607a9@nixpkgs.nixlore.dev>
In-Reply-To: <326598@nixpkgs.nixlore.dev>
References: <326598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326598/commits/2b71767607a9efd128a79e40de1475aaea72db62
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/got/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/got/package.nix b/pkgs/by-name/go/got/package.nix
index 24d42faa6ca7..0f1432d4cc21 100644
--- a/pkgs/by-name/go/got/package.nix
+++ b/pkgs/by-name/go/got/package.nix
@@ -14,12 +14,18 @@
 , autoPatchelfHook
 , testers
 , signify
+, overrideSDK
 , withSsh ? true, openssh
 # Default editor to use when neither VISUAL nor EDITOR are defined
 , defaultEditor ? null
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+let
+  stdenv' = if stdenv.isDarwin && stdenv.isx86_64
+    then overrideSDK stdenv "11.0"
+    else stdenv;
+in
+stdenv'.mkDerivation (finalAttrs: {
   pname = "got";
   version = "0.101";
 
