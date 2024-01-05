From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: fix webui if no custom webui is specified
Date: Fri, 05 Jan 2024 19:25:00 +0000
Message-ID: <278975.rc1443295196@nixpkgs.nixlore.dev>
In-Reply-To: <278975.rc1443268546@nixpkgs.nixlore.dev>
References: <278975@nixpkgs.nixlore.dev> <278975.rc1443268546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278975#discussion_r1443295196
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -253,9 +253,9 @@ in
>        };
>  
>        webHome = mkOption {
> -        type = types.nullOr types.path;
> -        default = null;
> -        example = "pkgs.flood-for-transmission";
> +        type = types.path;
> +        default = "${cfg.package}/share/transmission/web";

Rollbacked this part
