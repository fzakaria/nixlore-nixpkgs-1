From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Thu, 07 Mar 2024 23:28:31 +0000
Message-ID: <281192.rc1516978690@nixpkgs.nixlore.dev>
In-Reply-To: <281192.rc1516877303@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev> <281192.rc1516877303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#discussion_r1516978690
X-GitHub-Login: esclear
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

The breakage on aarch64 is essentially [this](https://github.com/rust-lang/rust-bindgen/issues/2693) bindgen issue, reported [here](https://github.com/pgcentralfoundation/pgrx/issues/1429) for pgrx, which is the issue seen in the [failed aarch64 build](https://logs.ofborg.org/?key=nixos/nixpkgs.287632&attempt_id=ad35c13e-ece2-4243-b2db-0278e8f7b926).
