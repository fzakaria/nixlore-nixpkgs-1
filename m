From: "themadbit" <marktanui75@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add serve as runtime dependency
Date: Tue, 29 Apr 2025 07:47:00 +0000
Message-ID: <402757.patch.3c30b72f6010@nixpkgs.nixlore.dev>
In-Reply-To: <402757@nixpkgs.nixlore.dev>
References: <402757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402757/commits/3c30b72f601024707277e113336ff372c3b31b74
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dokieli/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
index 974c59d25489..133350bb9f0c 100644
--- a/pkgs/by-name/do/dokieli/package.nix
+++ b/pkgs/by-name/do/dokieli/package.nix
@@ -7,10 +7,12 @@
   xsel,
   yarn-berry_4,
   unstableGitUpdater,
+  nodePackages,
 }:
 
 let
   yarn-berry = yarn-berry_4;
+  serve = nodePackages.serve;
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -51,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
         lib.makeBinPath ([
           nodejs
           xsel
+          serve
         ])
       }   \
       --add-flags serve                                      \
