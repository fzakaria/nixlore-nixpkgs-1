From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Thu, 07 Mar 2024 22:39:50 +0000
Message-ID: <281192.rc1516931349@nixpkgs.nixlore.dev>
In-Reply-To: <281192.rc1516877303@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev> <281192.rc1516877303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#discussion_r1516931349
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +    updateScript = nix-update-script { };
> +    tests = {
> +      pgvecto-rs = nixosTests.pgvecto-rs;
> +    };
> +  };
> +
> +  meta = with lib; {
> +    broken = (stdenv.isLinux && stdenv.isAarch64) || stdenv.isDarwin;

I think @Atemu advocated for `broken` instead of `platforms` here: https://github.com/NixOS/nixpkgs/pull/287632#discussion_r1513851890

As for why it's broken in linux_aarch64, I personally have no idea as I personally don't have any ARM machine to try it out. Judging from [comments in the other PR](https://github.com/NixOS/nixpkgs/pull/287632#issuecomment-1971770586), it seems to be an issue with bindgen that has already been resolved, but pgvecto-rs hasn't incorporated the changes yet; I'll add that as a comment.
As for darwin, I don't see any official builds from pgvecto-rs, but darwin is listed in the `targets` section of the [`rust-toolchain.toml`](https://github.com/tensorchord/pgvecto.rs/blob/875a20e412f041c2145ce698d6cc545ab0847ec2/rust-toolchain.toml) file upstream, so _in theory_ it should work. Again, I don't own any `darwin` device, so I can't really test this.
