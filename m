From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Mon, 24 Mar 2025 15:46:50 +0000
Message-ID: <392710.rc2010446953@nixpkgs.nixlore.dev>
In-Reply-To: <392710.rc2010436552@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev> <392710.rc2010436552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#discussion_r2010446953
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/vectorchord.nix b/nixos/tests/postgresql/vectorchord.nix
> @@ -0,0 +1,79 @@
> [...]
> +    INSERT INTO items (embedding) SELECT ARRAY[random(), random(), random()]::real[] FROM generate_series(1, 1000);
> +
> +    CREATE INDEX ON items USING vchordrq (embedding vector_l2_ops) WITH (options = $$
> +    residual_quantization = true
> +    [build.internal]
> +    lists = [4096]
> +    spherical_centroids = false
> +    $$);

Didn't know that existed, will look into that, thanks!
