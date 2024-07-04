From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Remove buildFreebsd from excluded-attrnames-at-any-depth
Date: Thu, 04 Jul 2024 23:07:40 +0000
Message-ID: <324696.patch.48d1364929a0@nixpkgs.nixlore.dev>
In-Reply-To: <324696@nixpkgs.nixlore.dev>
References: <324696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324696/commits/48d1364929a0f3baa91f16f1fb94a619e8a696b5
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/package-set.nix  | 4 +++-
 pkgs/top-level/release-attrpaths-superset.nix | 1 -
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/package-set.nix b/pkgs/os-specific/bsd/freebsd/package-set.nix
index e9f45ed64c70..b222bc362f40 100644
--- a/pkgs/os-specific/bsd/freebsd/package-set.nix
+++ b/pkgs/os-specific/bsd/freebsd/package-set.nix
@@ -21,7 +21,9 @@ lib.packagesFromDirectoryRecursive {
   patches = ./patches + "/${self.versionData.revision}";
 
   # Keep the crawled portion of Nixpkgs finite.
-  buildFreebsd = lib.dontRecurseIntoAttrs buildFreebsd;
+  buildFreebsd = lib.dontRecurseIntoAttrs buildFreebsd // {
+    __attrsFailEvaluation = true;
+  };
 
   ports = fetchzip {
     url = "https://cgit.freebsd.org/ports/snapshot/ports-dde3b2b456c3a4bdd217d0bf3684231cc3724a0a.tar.gz";
diff --git a/pkgs/top-level/release-attrpaths-superset.nix b/pkgs/top-level/release-attrpaths-superset.nix
index 7a2b04169f4d..913cf0e6d7bf 100644
--- a/pkgs/top-level/release-attrpaths-superset.nix
+++ b/pkgs/top-level/release-attrpaths-superset.nix
@@ -75,7 +75,6 @@ let
     newScope = true;
     scope = true;
     pkgs = true;
-    buildFreebsd = true;
     callPackage = true;
     mkDerivation = true;
     overrideDerivation = true;
