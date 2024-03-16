From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: add declarative substituters option
Date: Sat, 16 Mar 2024 18:29:15 +0000
Message-ID: <294686.rc1527213169@nixpkgs.nixlore.dev>
In-Reply-To: <294686.patch.f1210510fe49@nixpkgs.nixlore.dev>
References: <294686@nixpkgs.nixlore.dev> <294686.patch.f1210510fe49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294686#discussion_r1527213169
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
> @@ -197,6 +259,11 @@ in
>  
>    config = lib.mkIf cfg.enable (lib.mkMerge [
>      {
> +      services.guix.extraArgs =
> +        lib.optionals (cfg.substituters.urls != [ ]) [
> +          "--substitute-urls='${lib.concatStringsSep " " cfg.substituters.urls}'"
> +        ];
> +

I'd suggest adding `--substitute-urls=...` directly to the systemd service script instead of combining it with `services.guix.extraArgs`.
