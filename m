From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Avoid top-level `with ...;` in `nixos/doc/`
Date: Thu, 28 Mar 2024 08:03:08 +0000
Message-ID: <299650.rc1542477449@nixpkgs.nixlore.dev>
In-Reply-To: <299650.patch.58f791c7652b@nixpkgs.nixlore.dev>
References: <299650@nixpkgs.nixlore.dev> <299650.patch.58f791c7652b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299650#discussion_r1542477449
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -176,7 +200,7 @@ in
>        enable = mkOption {
>          type = types.bool;
>          default = true;
> -        description = lib.mdDoc ''
> +        description = mdDoc ''

@pennae @infinisil; I guess these `mdDoc` markers are not needed anymore?
Since @philiptaron is cleaning the `with` statements we could also remove this unneded filewide "global"
