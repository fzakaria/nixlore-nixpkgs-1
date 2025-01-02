From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/komga: introduce 'settings' option
Date: Thu, 02 Jan 2025 20:34:11 +0000
Message-ID: <345594.rc1901239766@nixpkgs.nixlore.dev>
In-Reply-To: <345594.patch.745f78a683e8@nixpkgs.nixlore.dev>
References: <345594@nixpkgs.nixlore.dev> <345594.patch.745f78a683e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345594#discussion_r1901239766
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/komga.nix b/nixos/modules/services/web-apps/komga.nix
> @@ -66,9 +104,17 @@ in
>          };
>        };
>  
> +      systemd.tmpfiles.settings."10-komga" = {
> +        ${cfg.stateDir}.d = {
> +          inherit (cfg) user group;
> +        };
> +        "${cfg.stateDir}/application.yml"."L+" = {

TIL `L+` [symlink to [re]create](https://www.freedesktop.org/software/systemd/man/latest/tmpfiles.d.html)
