From: "Vonfry" <dev@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ly: 1.0.2 -> 1.0.3
Date: Wed, 02 Apr 2025 15:06:50 +0000
Message-ID: <395511.patch.6e3de73b9feb@nixpkgs.nixlore.dev>
In-Reply-To: <395511@nixpkgs.nixlore.dev>
References: <395511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395511/commits/6e3de73b9feb2a59639b3b6ac0728e30a6e6ac33
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../display-managers/ly/default.nix           | 12 ++---
 .../applications/display-managers/ly/deps.nix | 51 ++++++++++---------
 2 files changed, 34 insertions(+), 29 deletions(-)

diff --git a/pkgs/applications/display-managers/ly/default.nix b/pkgs/applications/display-managers/ly/default.nix
index d7089ecee755..dcd17d426390 100644
--- a/pkgs/applications/display-managers/ly/default.nix
+++ b/pkgs/applications/display-managers/ly/default.nix
@@ -5,25 +5,25 @@
   linux-pam,
   libxcb,
   makeBinaryWrapper,
-  zig_0_12,
+  zig_0_13,
   callPackage,
   nixosTests,
 }:
 
 stdenv.mkDerivation {
   pname = "ly";
-  version = "1.0.2";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     owner = "fairyglade";
     repo = "ly";
-    rev = "v1.0.2";
-    hash = "sha256-VUtNEL7Te/ba+wvL0SsUHlyv2NPmkYKs76TnW8r3ysw=";
+    rev = "v1.0.3";
+    hash = "sha256-TsEn0kH7j4myjjgwHnbOUmIZjHn8A1d/7IjamoWxpXQ=";
   };
 
   nativeBuildInputs = [
     makeBinaryWrapper
-    zig_0_12.hook
+    zig_0_13.hook
   ];
   buildInputs = [
     libxcb
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
   postPatch = ''
     ln -s ${
       callPackage ./deps.nix {
-        zig = zig_0_12;
+        zig = zig_0_13;
       }
     } $ZIG_GLOBAL_CACHE_DIR/p
   '';
diff --git a/pkgs/applications/display-managers/ly/deps.nix b/pkgs/applications/display-managers/ly/deps.nix
index c1f733aebc99..17a9803b92f2 100644
--- a/pkgs/applications/display-managers/ly/deps.nix
+++ b/pkgs/applications/display-managers/ly/deps.nix
@@ -10,6 +10,9 @@
   name ? "zig-packages",
 }:
 
+with builtins;
+with lib;
+
 let
   unpackZigArtifact =
     { name, artifact }:
@@ -35,15 +38,16 @@ let
       name,
       url,
       hash,
+      rev ? throw "rev is required, remove and regenerate the zon2json-lock file",
     }:
     let
-      parts = lib.splitString "#" url;
-      base = lib.elemAt parts 0;
-      rev = lib.elemAt parts 1;
+      parts = splitString "#" url;
+      url_base = elemAt parts 0;
+      url_without_query = elemAt (splitString "?" url_base) 0;
     in
     fetchgit {
       inherit name rev hash;
-      url = base;
+      url = url_without_query;
       deepClone = false;
     };
 
@@ -52,20 +56,25 @@ let
       name,
       url,
       hash,
-    }:
+      ...
+    }@args:
     let
-      parts = lib.splitString "://" url;
-      proto = lib.elemAt parts 0;
-      path = lib.elemAt parts 1;
+      parts = splitString "://" url;
+      proto = elemAt parts 0;
+      path = elemAt parts 1;
       fetcher = {
-        "git+http" = fetchGitZig {
-          inherit name hash;
-          url = "http://${path}";
-        };
-        "git+https" = fetchGitZig {
-          inherit name hash;
-          url = "https://${path}";
-        };
+        "git+http" = fetchGitZig (
+          args
+          // {
+            url = "http://${path}";
+          }
+        );
+        "git+https" = fetchGitZig (
+          args
+          // {
+            url = "https://${path}";
+          }
+        );
         http = fetchZig {
           inherit name hash;
           url = "http://${path}";
@@ -74,21 +83,17 @@ let
           inherit name hash;
           url = "https://${path}";
         };
-        file = unpackZigArtifact {
-          inherit name;
-          artifact = /. + path;
-        };
       };
     in
     fetcher.${proto};
 in
 linkFarm name [
   {
-    name = "122014e73fd712190e109950837b97f6143f02d7e2b6986e1db70b6f4aadb5ba6a0d";
+    name = "122062d301a203d003547b414237229b09a7980095061697349f8bef41be9c30266b";
     path = fetchZigArtifact {
       name = "clap";
-      url = "https://github.com/Hejsil/zig-clap/archive/8c98e6404b22aafc0184e999d8f068b81cc22fa1.tar.gz";
-      hash = "sha256-3P9LyIlq4eNMOe+/jdVJgECfzveSUuRzTf9yhT4t8Zo=";
+      url = "https://github.com/Hejsil/zig-clap/archive/refs/tags/0.9.1.tar.gz";
+      hash = "sha256-7qxm/4xb+58MGG+iUzssUtR97OG2dRjAqyS0BAet4HY=";
     };
   }
   {
