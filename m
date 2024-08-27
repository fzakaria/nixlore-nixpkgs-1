From: =?utf-8?q?Jos=C3=A9_Ribeiro?= <work@jlbribeiro.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] feishin: 0.7.1 -> 0.7.3
Date: Tue, 27 Aug 2024 20:26:27 +0000
Message-ID: <337789.patch.f7d1c7b9f244@nixpkgs.nixlore.dev>
In-Reply-To: <337789@nixpkgs.nixlore.dev>
References: <337789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337789/commits/f7d1c7b9f2448716e8fa5349cf50acae7b529db3
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jeffvli/feishin/compare/v0.7.1...v0.7.3
Changelog:
- https://github.com/jeffvli/feishin/releases/tag/v0.7.2
- https://github.com/jeffvli/feishin/releases/tag/v0.7.3

Feishin now depends on Electron v31
(https://github.com/jeffvli/feishin/commit/fd893224b37268defb6377a477304cf7eaea2fbe),
which is not packaged yet: https://github.com/NixOS/nixpkgs/issues/325428

(cherry picked from commit bd6cce921864449860b6681fdb52df52e4a0cb45)
---
 pkgs/by-name/fe/feishin/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
index 90561314fec9..cd97313f2c87 100644
--- a/pkgs/by-name/fe/feishin/package.nix
+++ b/pkgs/by-name/fe/feishin/package.nix
@@ -11,13 +11,13 @@
 }:
 let
   pname = "feishin";
-  version = "0.7.1";
+  version = "0.7.3";
 
   src = fetchFromGitHub {
     owner = "jeffvli";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-eNGHrSF/MgRHh0CVc0l8denZIbAnPXwFCZJZcvF+Xtc=";
+    hash = "sha256-UOY0wjWGK7sal/qQbbkHjFUIA49QtbO+Ei6hSTOyHWk=";
   };
 
   electron = electron_27;
@@ -26,7 +26,7 @@ buildNpmPackage {
   inherit pname version;
 
   inherit src;
-  npmDepsHash = "sha256-7oh5bl5APAvzb/TxHMUP/saRWLwuP9xqGvn7/RDhFk8=";
+  npmDepsHash = "sha256-FLo8FCpxvh2Iqd3pkpgwRZ4f2viX4iET64VAuXN362g=";
 
   npmFlags = [ "--legacy-peer-deps" ];
   makeCacheWritable = true;
@@ -60,7 +60,7 @@ buildNpmPackage {
         inherit version;
 
         src = "${src}/release/app";
-        npmDepsHash = "sha256-NgWPr3mctn7f6X2JFsbdNNHkN84RRlLAywqfbyahCQw=";
+        npmDepsHash = "sha256-fQV2yqyNZCjeNUekBaXUsND2lIZYYz07YQ6TGoFxT9Q=";
 
         npmFlags = [ "--ignore-scripts" ];
         dontNpmBuild = true;
