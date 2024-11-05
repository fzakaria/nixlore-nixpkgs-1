From: =?utf-8?q?Pierre-=C3=89tienne_Meunier?= <pe@pijul.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustCrate: allowing setupHooks to run for library crates
Date: Tue, 05 Nov 2024 23:01:35 +0000
Message-ID: <353930.patch.24208776aa9d@nixpkgs.nixlore.dev>
In-Reply-To: <353930@nixpkgs.nixlore.dev>
References: <353930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353930/commits/24208776aa9d89e86865d4cb9a4261ae5c2d9a67
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this commit, crate dependencies were handled by a special argument to mkDerivation called `dependencies`. Unfortunately, this doesn't run dependencies' setupHooks.
---
 pkgs/build-support/rust/build-rust-crate/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
index db9c2d784f6b..0012c7e16c20 100644
--- a/pkgs/build-support/rust/build-rust-crate/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/default.nix
@@ -282,10 +282,10 @@ crate_: lib.makeOverridable
       nativeBuildInputs = [ rust cargo jq ]
         ++ lib.optionals stdenv.hasCC [ stdenv.cc ]
         ++ lib.optionals stdenv.buildPlatform.isDarwin [ libiconv ]
-        ++ (crate.nativeBuildInputs or [ ]) ++ nativeBuildInputs_;
-      buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ] ++ (crate.buildInputs or [ ]) ++ buildInputs_;
-      dependencies = map lib.getLib dependencies_;
-      buildDependencies = map lib.getLib buildDependencies_;
+        ++ (crate.nativeBuildInputs or [ ]) ++ nativeBuildInputs_ ++ (map lib.getLib buildDependencies_);
+      buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ] ++ (crate.buildInputs or [ ]) ++ buildInputs_ ++ (map lib.getLib dependencies_);
+      dependencies = dependencies_ ++ map lib.getLib dependencies_;
+      buildDependencies = buildDependencies_ ++ map lib.getLib buildDependencies_;
 
       completeDeps = lib.unique (dependencies ++ lib.concatMap (dep: dep.completeDeps) dependencies);
       completeBuildDeps = lib.unique (
