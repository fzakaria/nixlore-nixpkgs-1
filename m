From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pgbouncer: add services.pgbouncer.settings option
Date: Tue, 14 May 2024 15:54:40 +0000
Message-ID: <308700.rc1600285914@nixpkgs.nixlore.dev>
In-Reply-To: <308700.rc1599974999@nixpkgs.nixlore.dev>
References: <308700@nixpkgs.nixlore.dev> <308700.rc1599974999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308700#discussion_r1600285914
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/pgbouncer.nix b/nixos/modules/services/databases/pgbouncer.nix
> @@ -1,543 +1,58 @@
> [...]
> -    # Authentication settings
> -    authType = mkOption {
> -      type = types.enum [ "cert" "md5" "scram-sha-256" "plain" "trust" "any" "hba" "pam" ];
> -      default = "md5";
> +    settings = lib.mkOption {
> +      type = settingsFormat.type;
> +      default = { };
>        description = ''

How do we decide which settings deserve to show up in search? In addition to that, I assume that people that need PgBouncer are actually familiar with all the options, and non-NixOS-specific options add a lot of noise to the search results (at least that is the case for me in current pgbouncer module implementation).
