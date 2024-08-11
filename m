From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Sun, 11 Aug 2024 19:19:01 +0000
Message-ID: <324127.rc1713043056@nixpkgs.nixlore.dev>
In-Reply-To: <324127@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1713043056
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgrx/default.nix b/pkgs/development/tools/rust/cargo-pgrx/default.nix

I've looked a bit more into this and it seems like the culprit is commit 2a13929e1f191b3690dd2f2db13098b04adb9043.

The following fix is a bit easier and does not involve patching `cargo-pgrx`:

```diff
diff --git a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
index b4cbb95150a7b..2c710a2964e43 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
@@ -119,7 +119,7 @@ let
 
       NIX_PGLIBDIR="${postgresql}/lib" \
       PGRX_BUILD_FLAGS="--frozen -j $NIX_BUILD_CORES ${builtins.concatStringsSep " " cargoBuildFlags}" \
-      RUSTFLAGS="${lib.optionalString stdenv.isDarwin "-Clink-args=-Wl,-undefined,dynamic_lookup"}" \
+      ${lib.optionalString stdenv.isDarwin ''RUSTFLAGS="-Clink-args=-Wl,-undefined,dynamic_lookup"''} \
       cargo pgrx package \
         --pg-config ${postgresql}/bin/pg_config \
         ${maybeDebugFlag} \
```

I'm thinking about opening a separate PR to fix this instead of waiting for this PR since I know there are people using `pgvecto-rs` from the unstable branch (they have opened an issue about build failures before). What do you think?

cc @happysalada
