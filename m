From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: change option `enableTCPIP` to actually mean TCP/IP.
Date: Tue, 05 Nov 2024 14:09:27 +0000
Message-ID: <353707.rc1829420030@nixpkgs.nixlore.dev>
In-Reply-To: <353707.patch.2b3a2f48942f@nixpkgs.nixlore.dev>
References: <353707@nixpkgs.nixlore.dev> <353707.patch.2b3a2f48942f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353707#discussion_r1829420030
X-GitHub-Login: SuperSandro2000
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

Is that ipv6 localhost ::1 and 127.0.0.1 on ipv4 only systems?
