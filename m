From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPackages.buildRustPackages: allow one level of introspection before applying __attrsFailEvaluation
Date: Thu, 04 Jul 2024 18:44:44 +0000
Message-ID: <324633.patch.4122d072e5c3@nixpkgs.nixlore.dev>
In-Reply-To: <324633@nixpkgs.nixlore.dev>
References: <324633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324633/commits/4122d072e5c32490b8da55975f84e03743eb47f9
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
index 31501e668c89..788f8e67da08 100644
--- a/pkgs/development/compilers/rust/default.nix
+++ b/pkgs/development/compilers/rust/default.nix
@@ -65,7 +65,10 @@ in
       bootRustPlatform = makeRustPlatform bootstrapRustPackages;
     in {
       # Packages suitable for build-time, e.g. `build.rs`-type stuff.
-      buildRustPackages = (selectRustPackage pkgsBuildHost).packages.stable // { __attrsFailEvaluation = true; };
+      buildRustPackages = (selectRustPackage pkgsBuildHost).packages.stable // {
+        # Prevent `pkgs/top-level/release-attrpaths-superset.nix` from recursing more than one level here.
+        buildRustPackages = self.buildRustPackages // { __attrsFailEvaluation = true; };
+      };
       # Analogous to stdenv
       rustPlatform = makeRustPlatform self.buildRustPackages;
       rustc-unwrapped = self.callPackage ./rustc.nix ({
