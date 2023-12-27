From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix `cloudflared` service so that `warp-routing` attribute is added to config file.
Date: Wed, 27 Dec 2023 22:15:43 +0000
Message-ID: <267223.rc1437273451@nixpkgs.nixlore.dev>
In-Reply-To: <267223.patch.b34c64b86662@nixpkgs.nixlore.dev>
References: <267223@nixpkgs.nixlore.dev> <267223.patch.b34c64b86662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267223#discussion_r1437273451
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
> @@ -179,7 +179,7 @@ in
>            warp-routing = {
>              enabled = mkOption {
>                type = with types; nullOr bool;
> -              default = null;
> +              default = false;

There is a reason for this option to be null: it facilitates filtering of options which were not picked by a user from the resulting config
