From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] ly: remove with statements
Date: Fri, 16 Aug 2024 21:28:50 +0000
Message-ID: <335232.patch.9c61e1077606@nixpkgs.nixlore.dev>
In-Reply-To: <335232@nixpkgs.nixlore.dev>
References: <335232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335232/commits/9c61e1077606f384e8af13b6e80a5e692f6d426d
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/display-managers/ly/deps.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/display-managers/ly/deps.nix b/pkgs/applications/display-managers/ly/deps.nix
index 0269a8e8190a..c1f733aebc99 100644
--- a/pkgs/applications/display-managers/ly/deps.nix
+++ b/pkgs/applications/display-managers/ly/deps.nix
@@ -10,8 +10,6 @@
   name ? "zig-packages",
 }:
 
-with lib;
-
 let
   unpackZigArtifact =
     { name, artifact }:
@@ -39,9 +37,9 @@ let
       hash,
     }:
     let
-      parts = splitString "#" url;
-      base = elemAt parts 0;
-      rev = elemAt parts 1;
+      parts = lib.splitString "#" url;
+      base = lib.elemAt parts 0;
+      rev = lib.elemAt parts 1;
     in
     fetchgit {
       inherit name rev hash;
@@ -56,9 +54,9 @@ let
       hash,
     }:
     let
-      parts = splitString "://" url;
-      proto = elemAt parts 0;
-      path = elemAt parts 1;
+      parts = lib.splitString "://" url;
+      proto = lib.elemAt parts 0;
+      path = lib.elemAt parts 1;
       fetcher = {
         "git+http" = fetchGitZig {
           inherit name hash;
