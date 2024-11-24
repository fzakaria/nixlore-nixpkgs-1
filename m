From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: fix build with GCC 14
Date: Sun, 24 Nov 2024 23:42:26 +0000
Message-ID: <357774.rc1855583735@nixpkgs.nixlore.dev>
In-Reply-To: <357774.rc1855572739@nixpkgs.nixlore.dev>
References: <357774@nixpkgs.nixlore.dev> <357774.rc1855572739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357774#discussion_r1855583735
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

Switching it over seems like the best idea. I think that we don’t want the MySQL server in the MariaDB server’s build closure, and probably don’t want MySQL stuff in the desktop closure at all :)

Of course I’m assuming that `DBD::MariaDB` builds…
