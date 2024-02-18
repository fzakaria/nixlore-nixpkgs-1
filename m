From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Sun, 18 Feb 2024 12:47:47 +0000
Message-ID: <281192.rc1493758586@nixpkgs.nixlore.dev>
In-Reply-To: <281192.rc1452646053@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev> <281192.rc1452646053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#discussion_r1493758586
X-GitHub-Login: diogotcorreia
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

It seems to be more complicated than that, since `makeRustPlatform` doesn't seem to take a `clang` argument.

Here is an example from nixpkgs exactly for `bindgenHook`:
https://github.com/NixOS/nixpkgs/blob/05622108143ab54915f89b39d00cd9ae230ff511/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix#L117-L126

Thanks for pointing me in the right direction! :)
