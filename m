From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebsd.ports: fetchzip -> fetchgit
Date: Wed, 22 Jan 2025 21:22:04 +0000
Message-ID: <375936.patch.27d81461db43@nixpkgs.nixlore.dev>
In-Reply-To: <375936@nixpkgs.nixlore.dev>
References: <375936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375936/commits/27d81461db43ccd7fcc081ceada8dc75b7d6f7de
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Snapshot downloads seem to have been disabled, and now return 400.

(cherry picked from commit c4cca0b7ffa2e5bcfab5ff5c29a0593b78f911b8)
---
 pkgs/os-specific/bsd/freebsd/package-set.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/package-set.nix b/pkgs/os-specific/bsd/freebsd/package-set.nix
index b222bc362f40..fa4a2cade26f 100644
--- a/pkgs/os-specific/bsd/freebsd/package-set.nix
+++ b/pkgs/os-specific/bsd/freebsd/package-set.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   stdenvNoCC,
-  fetchzip,
+  fetchgit,
   sourceData,
   versionData,
   buildFreebsd,
@@ -25,8 +25,9 @@ lib.packagesFromDirectoryRecursive {
     __attrsFailEvaluation = true;
   };
 
-  ports = fetchzip {
-    url = "https://cgit.freebsd.org/ports/snapshot/ports-dde3b2b456c3a4bdd217d0bf3684231cc3724a0a.tar.gz";
+  ports = fetchgit {
+    url = "https://git.FreeBSD.org/ports.git";
+    rev = "dde3b2b456c3a4bdd217d0bf3684231cc3724a0a";
     sha256 = "BpHqJfnGOeTE7tkFJBx0Wk8ryalmf4KNTit/Coh026E=";
   };
 
