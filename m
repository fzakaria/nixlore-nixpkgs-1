From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] ci/parse: test for nix 2.3 and lix
Date: Mon, 05 May 2025 20:02:33 +0000
Message-ID: <404466.patch.101a271eed66@nixpkgs.nixlore.dev>
In-Reply-To: <404466@nixpkgs.nixlore.dev>
References: <404466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404466/commits/101a271eed66eb4c2ec5b1e286c92e154c0f51eb
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the minimum nix version and the latest lix version to the
matrix of parse checks. Especially the minimum nix version is relevant,
because parsing routinely breaks because of introduction of newer
syntax.

Adding lix just completes the picture.
---
 .github/workflows/nix-parse-v2.yml | 3 ++-
 ci/default.nix                     | 2 ++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/.github/workflows/nix-parse-v2.yml b/.github/workflows/nix-parse-v2.yml
index 706cc34619bb..019ad770672b 100644
--- a/.github/workflows/nix-parse-v2.yml
+++ b/.github/workflows/nix-parse-v2.yml
@@ -27,4 +27,5 @@ jobs:
 
       - name: Parse all nix files
         run: |
-          nix-build ci -A parse
+          # Tests multiple versions at once, let's make sure all of them run, so keep-going.
+          nix-build ci -A parse --keep-going
diff --git a/ci/default.nix b/ci/default.nix
index 67b1eddf1000..dd21e1858492 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -78,6 +78,8 @@ in
   manual-nixpkgs-tests = (import ../pkgs/top-level/release.nix { }).manual.tests;
   parse = pkgs.lib.recurseIntoAttrs {
     latest = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.latest; };
+    lix = pkgs.callPackage ./parse.nix { nix = pkgs.lix; };
+    minimum = pkgs.callPackage ./parse.nix { nix = pkgs.nixVersions.minimum; };
   };
   shell = import ../shell.nix { inherit nixpkgs system; };
 }
