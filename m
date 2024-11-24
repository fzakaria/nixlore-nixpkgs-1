From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: fix build with GCC 14
Date: Sun, 24 Nov 2024 23:11:00 +0000
Message-ID: <357774.rc1855572739@nixpkgs.nixlore.dev>
In-Reply-To: <357774.patch.6dcdf8a0fe45@nixpkgs.nixlore.dev>
References: <357774@nixpkgs.nixlore.dev> <357774.patch.6dcdf8a0fe45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357774#discussion_r1855572739
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -7194,17 +7194,29 @@ with self; {
> [...]
> +      TestDeep
> +      TestDistManifest
> +      TestPod
> +      pkgs.libmysqlconnectorcpp
> +      pkgs.libxcrypt
> +      pkgs.openssl
> +      pkgs.zstd
> +    ];

So, I forget the details of the MySQL/MariaDB split, but: previously we were using `libmysqlclient`, which is actually `mariadb-connector-c`. Now we’re pulling in an entire build of actual MySQL and `libmysqlconnectorcpp` which also seems to be a MySQL thing. I’m not saying this is necessarily a problem but I want to make sure we want to include MySQL in the default desktop closure, and indeed the closure of `mariadb-server` itself?

There’s also `DBD::MariaDB` – I don’t know if it’s compatible with `mytop` or not, but maybe we should be using that instead? cc @Conni2461 @dasJ
