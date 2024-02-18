From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Sun, 18 Feb 2024 08:38:37 +0000
Message-ID: <281192.rc1493674550@nixpkgs.nixlore.dev>
In-Reply-To: <281192.rc1452646053@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev> <281192.rc1452646053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#discussion_r1493674550
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +, postgresql
> +, buildPgrxExtension
> +, fetchFromGitHub
> +, pkg-config
> +, cargo-pgrx
> +, fetchCrate
> +, openssl
> +, clang

I don't know this section of Nixpkgs very well but, reading the source a bit, it appears you can create your own `rustPlatform` using `makeRustPlatform` and pass it your desired version of `clang`.

i.e.

```Nix
makeRustPlatform {
  clang = clang_16;
  inherit rustc cargo;
}
```

https://nixos.org/manual/nixpkgs/stable/#using-rust-nightly-in-a-derivation-with-buildrustpackage
