From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Mon, 15 Jan 2024 18:01:28 +0000
Message-ID: <281192.rc1452646053@nixpkgs.nixlore.dev>
In-Reply-To: <281192.patch.6b97ba66a467@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev> <281192.patch.6b97ba66a467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#discussion_r1452646053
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

Upstream specifically indicates that only clang 16 is supported. How can I force the `rustPlatform.bindgenHook` (used here https://github.com/NixOS/nixpkgs/blob/0b8ab4847846f3e4f0d0fb1494eeb120ab21b0a4/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix#L110) to use that specific version of clang?
