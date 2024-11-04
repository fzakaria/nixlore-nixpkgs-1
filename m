From: "m1dugh" <m1dugh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: change option `enableTCPIP` to actually mean TCP/IP.
Date: Mon, 04 Nov 2024 21:08:38 +0000
Message-ID: <353707.rc1828392287@nixpkgs.nixlore.dev>
In-Reply-To: <353707.patch.2b3a2f48942f@nixpkgs.nixlore.dev>
References: <353707@nixpkgs.nixlore.dev> <353707.patch.2b3a2f48942f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353707#discussion_r1828392287
X-GitHub-Login: m1dugh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -361,12 +361,25 @@ in
> [...]
>          description = ''
> -          Whether PostgreSQL should listen on all network interfaces.
> -          If disabled, the database can only be accessed via its Unix
> -          domain socket or via TCP connections to localhost.
> +          Whether PostgreSQL should listen on network interfaces.
> +          If 'false', the database can only be accessed via its Unix
> +          domain socket.
> +          A value of 'null' defaults to 'true'.

Why setting the type to `nullOr bool` when the default is `true` ?
