From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: change option `enableTCPIP` to actually mean TCP/IP.
Date: Tue, 05 Nov 2024 09:47:54 +0000
Message-ID: <353707.rc1829045287@nixpkgs.nixlore.dev>
In-Reply-To: <353707.rc1828393031@nixpkgs.nixlore.dev>
References: <353707@nixpkgs.nixlore.dev> <353707.rc1828393031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353707#discussion_r1829045287
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -361,12 +361,25 @@ in
> [...]
> +        default = "localhost";
> +        description = ''
> +          The TCP/IP address(es) on which the server is to listen for connections from client applications.
> +          The value takes the form of a comma-separated list of host names and/or numeric IP addresses.
> +          The special entry * corresponds to all available IP interfaces.
> +
> +          See the PostgreSQL documentation on [listen_address](https://www.postgresql.org/docs/16/runtime-config-connection.html#GUC-LISTEN-ADDRESSES).
>          '';

I agree with this, however I am not sure whether the Nixpkgs policy is to map the settings of the services as close as possible ("The value takes the form of a comma-separated list of host names and/or numeric IP addresses")  or to provide a more abstract interface.

On a similar topic, other packages use alternative names for this such as `hosts`, `bind`, `listen`, `interface`, `ports`, ... `listen_addresses` is the name of the setting in PostgreSQL (and a few other services).
