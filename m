From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Mon, 26 Feb 2024 22:44:12 +0000
Message-ID: <281192.rc1503405759@nixpkgs.nixlore.dev>
In-Reply-To: <281192.rc1493770550@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev> <281192.rc1493770550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#discussion_r1503405759
X-GitHub-Login: PhilippWoelfel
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

> Relative paths are not part of a package's interface. We'll have to find a different solution.

Sorry, I didn't understand that comment, and I'm curious about this... Why is the relative path a problem? Also, for example, `pkgs/os-specific/darwin/apple-sdk-11.0/default.nix` does something similar:
```
    rustPlatform = pkgs.makeRustPlatform {
      inherit (pkgs.darwin.apple_sdk_11_0) stdenv;
      inherit (pkgs) rustc cargo;
    } // {
      inherit (pkgs.callPackage ../../../build-support/rust/hooks {
        inherit (pkgs.darwin.apple_sdk_11_0) stdenv;
        inherit (pkgs) cargo rustc;
        clang = mkCc pkgs.clang;
      }) bindgenHook;
    };
```
