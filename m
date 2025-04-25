From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typst: Inherit meta attributes from package, add maintainer
Date: Fri, 25 Apr 2025 18:54:23 +0000
Message-ID: <401841.patch.b41a1c5a5631@nixpkgs.nixlore.dev>
In-Reply-To: <401841@nixpkgs.nixlore.dev>
References: <401841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401841/commits/b41a1c5a563159e05cdef20305aa9278fe38e523
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Main motivation is lib.getExe working without a warning.
---
 pkgs/by-name/ty/typst/package.nix       | 1 +
 pkgs/by-name/ty/typst/with-packages.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/ty/typst/package.nix b/pkgs/by-name/ty/typst/package.nix
index cc22026c7462..7efdd3424d2d 100644
--- a/pkgs/by-name/ty/typst/package.nix
+++ b/pkgs/by-name/ty/typst/package.nix
@@ -73,6 +73,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       drupol
       figsoda
       kanashimia
+      RossSmyth
     ];
   };
 })
diff --git a/pkgs/by-name/ty/typst/with-packages.nix b/pkgs/by-name/ty/typst/with-packages.nix
index b142a0cbbe99..f2eac5743969 100644
--- a/pkgs/by-name/ty/typst/with-packages.nix
+++ b/pkgs/by-name/ty/typst/with-packages.nix
@@ -10,6 +10,7 @@ lib.makeOverridable (
   { ... }@typstPkgs:
   f:
   buildEnv {
+    inherit (typst) meta;
     name = "${typst.name}-env";
 
     paths = lib.foldl' (acc: p: acc ++ lib.singleton p ++ p.propagatedBuildInputs) [ ] (f typstPkgs);
