From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Tue, 27 Feb 2024 11:06:42 +0000
Message-ID: <281192.rc1504051993@nixpkgs.nixlore.dev>
In-Reply-To: <281192.rc1502420289@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev> <281192.rc1502420289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#discussion_r1504051993
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
> @@ -9,13 +9,17 @@
> [...]
>  let
>    # Upstream only works with clang 16, so we're pinning it here to
>    # avoid future incompatibility.
>    # See https://docs.pgvecto.rs/developers/development.html#environment, step 4
>    clang = clang_16;
> +  rustPlatform' = rustPlatform // {
> +    bindgenHook = rustPlatform.bindgenHook.override { inherit clang; };
> +  };

This is what we do for firefox: https://github.com/NixOS/nixpkgs/blob/9d422aeafc8780e1efe49f5891b70685d9c05c40/pkgs/applications/networking/browsers/firefox/common.nix#L177
