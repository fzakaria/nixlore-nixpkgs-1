From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rustPlatform.fetchCargoVendor: add allowGitDependencies
Date: Tue, 28 Jan 2025 09:41:30 +0000
Message-ID: <377512.patch.70d8494f7685@nixpkgs.nixlore.dev>
In-Reply-To: <377512@nixpkgs.nixlore.dev>
References: <377512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377512/commits/70d8494f7685ba694b918b2e8f61001e7388100b
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will make it possible to use fetchCargoVendor for packages that
are in the dependency graph of nix-prefetch-git, by having them opt
out of having nix-prefetch-git involved in fetching their
dependencies.
---
 pkgs/build-support/rust/fetch-cargo-vendor.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index 899c799c5fcc..e346ab659af6 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -35,6 +35,9 @@ in
   name ? if args ? pname && args ? version then "${args.pname}-${args.version}" else "cargo-deps",
   hash ? (throw "fetchCargoVendor requires a `hash` value to be set for ${name}"),
   nativeBuildInputs ? [ ],
+  # This is mostly for breaking infinite recursion where dependencies
+  # of nix-prefetch-git use fetchCargoVendor.
+  allowGitDependencies ? true,
   ...
 }@args:
 
@@ -53,11 +56,15 @@ let
     {
       name = "${name}-vendor-staging";
 
-      nativeBuildInputs = [
-        fetchCargoVendorUtil
-        nix-prefetch-git
-        cacert
-      ] ++ nativeBuildInputs;
+      nativeBuildInputs =
+        [
+          fetchCargoVendorUtil
+          cacert
+        ]
+        ++ lib.optionals allowGitDependencies [
+          nix-prefetch-git
+        ]
+        ++ nativeBuildInputs;
 
       buildPhase = ''
         runHook preBuild
