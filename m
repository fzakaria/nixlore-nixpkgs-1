From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: change option `enableTCPIP` to actually mean TCP/IP.
Date: Tue, 05 Nov 2024 09:39:46 +0000
Message-ID: <353707.rc1829032478@nixpkgs.nixlore.dev>
In-Reply-To: <353707.rc1828392287@nixpkgs.nixlore.dev>
References: <353707@nixpkgs.nixlore.dev> <353707.rc1828392287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353707#discussion_r1829032478
X-GitHub-Login: hoh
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

The new default is `null`. This has the same behavior as `true` but this makes it possible to show a warning only to users who have this option configured, not to users who left the default values.
