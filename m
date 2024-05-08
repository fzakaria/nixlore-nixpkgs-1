From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/forgejo: Small cleanups and service capability changes
Date: Wed, 08 May 2024 14:43:51 +0000
Message-ID: <306457.rc1594163725@nixpkgs.nixlore.dev>
In-Reply-To: <306457.rc1593343261@nixpkgs.nixlore.dev>
References: <306457@nixpkgs.nixlore.dev> <306457.rc1593343261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306457#discussion_r1594163725
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
> @@ -322,6 +322,20 @@ in
>                  description = "Disable external SSH feature.";
>                };
>  
> +              START_SSH_SERVER = mkOption {
> +                type = types.bool;
> +                default = false;

Last force-push/change broke eval.

The call signature of `mkOption` is different from `mkEnableOption`.

If you need help with that, let me know :)
