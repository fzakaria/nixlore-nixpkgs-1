From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Sun, 10 Mar 2024 10:59:55 +0000
Message-ID: <281192.rc1518821071@nixpkgs.nixlore.dev>
In-Reply-To: <281192.patch.6b97ba66a467@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev> <281192.patch.6b97ba66a467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#discussion_r1518821071
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +  meta = with lib; {
> +    # The pgrx 0.11.2 dependency is broken in aarch64-linux: https://github.com/pgcentralfoundation/pgrx/issues/1429
> +    # It is fixed in pgrx 0.11.3, but upstream is still using pgrx 0.11.2
> +    broken = (stdenv.isLinux && stdenv.isAarch64) || stdenv.isDarwin;
> +    description = "Scalable, Low-latency and Hybrid-enabled Vector Search in Postgres";
> +    homepage = "https://github.com/tensorchord/pgvecto.rs";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ diogotcorreia ];

@esclear Do you want to be added as a maintainer here as well?
