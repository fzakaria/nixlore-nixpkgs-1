From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Mon, 19 Feb 2024 09:52:42 +0000
Message-ID: <281192.rc1494286262@nixpkgs.nixlore.dev>
In-Reply-To: <281192.patch.6b97ba66a467@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev> <281192.patch.6b97ba66a467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#discussion_r1494286262
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +      "std_detect-0.1.5" =
> +        "sha256-RwWejfqyGOaeU9zWM4fbb/hiO1wMpxYPKEjLO0rtRmU=";
> +    };
> +  };
> +
> +  # Set appropriate version on vectors.control, otherwise it won't show up on PostgreSQL
> +  postPatch = ''
> +    sed -i "s/@CARGO_VERSION@/${version}/g" ./vectors.control

```suggestion
    substituteInPlace ./vectors.control --subst-var-by CARGO_VERSION ${version}
```
