From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pgbouncer: add services.pgbouncer.settings option
Date: Tue, 14 May 2024 12:50:39 +0000
Message-ID: <308700.rc1599974999@nixpkgs.nixlore.dev>
In-Reply-To: <308700.patch.bfb9d1825d54@nixpkgs.nixlore.dev>
References: <308700@nixpkgs.nixlore.dev> <308700.patch.bfb9d1825d54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308700#discussion_r1599974999
X-GitHub-Login: SuperSandro2000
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

I think it would be worth to keep some key settings to have them show up in search.nixos.org and have the types documented.
