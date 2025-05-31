From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/monero: add an option to use ip ban-list
Date: Sat, 31 May 2025 09:39:16 +0000
Message-ID: <412522.rc2117632992@nixpkgs.nixlore.dev>
In-Reply-To: <412522.rc2117627031@nixpkgs.nixlore.dev>
References: <412522@nixpkgs.nixlore.dev> <412522.rc2117627031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412522#discussion_r2117632992
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/monero.nix b/nixos/modules/services/networking/monero.nix
> @@ -64,6 +68,23 @@ in
>          '';
>        };
>  
> +      banlist.enable = lib.mkOption {
> +        type = lib.types.bool;
> +        default = true;

Once we require to provide banlist manually then yeah, but do you have any idea what would be a good idea to warn all users of this module to enable it? warn on every rebuild when something like services.monero.banlist.acknowledge is false?

again,

> The Monero Research Lab (MRL) has decided to recommend that **all** Monero node operators enable a ban list of suspected spy node IP addresses.
