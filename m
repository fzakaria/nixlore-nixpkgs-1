From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] flutter: fix cross compiling builds
Date: Fri, 10 May 2024 16:19:48 +0000
Message-ID: <310630.patch.019620a5795b@nixpkgs.nixlore.dev>
In-Reply-To: <310630@nixpkgs.nixlore.dev>
References: <310630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310630/commits/019620a5795bc1c2e206492883b69823bd6fd042
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
index e8eb88aacba2..a249236c9d21 100644
--- a/pkgs/development/compilers/flutter/default.nix
+++ b/pkgs/development/compilers/flutter/default.nix
@@ -19,7 +19,7 @@ let
       args = {
         inherit version engineVersion patches pubspecLock artifactHashes;
 
-        dart = dart.override {
+        dart = let dartOverride = {
           version = dartVersion;
           sources = {
             "${dartVersion}-x86_64-linux" = fetchzip {
@@ -43,7 +43,7 @@ let
               sha256 = dartHash.aarch64-darwin;
             };
           };
-        };
+        }; in dart.override dartOverride // { __spliced = lib.mapAttrs (_: dart: dart.override dartOverride) dart.__spliced; };
         src = fetchFromGitHub {
           owner = "flutter";
           repo = "flutter";
