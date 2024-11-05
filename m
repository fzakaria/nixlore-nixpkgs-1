From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: change option `enableTCPIP` to actually mean TCP/IP.
Date: Tue, 05 Nov 2024 15:47:42 +0000
Message-ID: <353707.rc1829591595@nixpkgs.nixlore.dev>
In-Reply-To: <353707.rc1829420030@nixpkgs.nixlore.dev>
References: <353707@nixpkgs.nixlore.dev> <353707.rc1829420030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353707#discussion_r1829591595
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -361,12 +361,25 @@ in
> [...]
> +          domain socket.
> +          A value of 'null' defaults to 'true'.
> +        '';
> +      };
> +
> +      listenAddresses = mkOption {
> +        type = types.str;
> +        default = "localhost";

According to the PostgreSQL documentation:
> The default value is localhost, which allows only local TCP/IP “loopback” connections to be made.
