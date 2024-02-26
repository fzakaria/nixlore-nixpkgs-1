From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Mon, 26 Feb 2024 08:44:31 +0000
Message-ID: <281192.rc1502226650@nixpkgs.nixlore.dev>
In-Reply-To: <281192.rc1493770550@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev> <281192.rc1493770550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#discussion_r1502226650
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +}:
> +
> +let
> +  # Upstream only works with clang 16, so we're pinning it here to
> +  # avoid future incompatibility.
> +  # See https://docs.pgvecto.rs/developers/development.html#environment, step 4
> +  rustPlatform' = rustPlatform // {
> +    inherit (callPackage ../../../../../build-support/rust/hooks {

This looks like a bug. It can be fixed with this:

```patch
diff --git a/pkgs/development/compilers/rust/make-rust-platform.nix b/pkgs/development/compilers/rust/make-rust-platform.nix
index e22cb6d594af..6ed724aae821 100644
--- a/pkgs/development/compilers/rust/make-rust-platform.nix
+++ b/pkgs/development/compilers/rust/make-rust-platform.nix
@@ -1,4 +1,4 @@
-{ lib, buildPackages, callPackage, cargo-auditable, stdenv, runCommand }@prev:
+{ lib, buildPackages, callPackage, callPackages, cargo-auditable, stdenv, runCommand }@prev:
 
 { rustc
 , cargo
@@ -34,7 +34,7 @@ rec {
   };
 
   # Hooks
-  inherit (callPackage ../../../build-support/rust/hooks {
+  inherit (callPackages ../../../build-support/rust/hooks {
     inherit stdenv cargo rustc;
   }) cargoBuildHook cargoCheckHook cargoInstallHook cargoNextestHook cargoSetupHook maturinBuildHook bindgenHook;
 }
```
