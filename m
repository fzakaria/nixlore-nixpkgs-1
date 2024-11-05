From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: change option `enableTCPIP` to actually mean TCP/IP.
Date: Tue, 05 Nov 2024 14:08:04 +0000
Message-ID: <353707.rc1829417694@nixpkgs.nixlore.dev>
In-Reply-To: <353707.patch.2b3a2f48942f@nixpkgs.nixlore.dev>
References: <353707@nixpkgs.nixlore.dev> <353707.patch.2b3a2f48942f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353707#discussion_r1829417694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -361,12 +361,25 @@ in
> [...]
> +        type = types.str;
> +        default = "localhost";
> +        description = ''
> +          The TCP/IP address(es) on which the server is to listen for connections from client applications.
> +          The value takes the form of a comma-separated list of host names and/or numeric IP addresses.
> +          The special entry * corresponds to all available IP interfaces.
> +
> +          See the PostgreSQL documentation on [listen_address](https://www.postgresql.org/docs/16/runtime-config-connection.html#GUC-LISTEN-ADDRESSES).

```suggestion
          See the PostgreSQL documentation on [listen_address](https://www.postgresql.org/docs/current/runtime-config-connection.html#GUC-LISTEN-ADDRESSES).
```
