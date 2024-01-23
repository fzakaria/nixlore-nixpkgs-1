From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use new tmpfiles API
Date: Tue, 23 Jan 2024 20:51:57 +0000
Message-ID: <280373.rc1463976616@nixpkgs.nixlore.dev>
In-Reply-To: <280373.patch.f5d513c5738e@nixpkgs.nixlore.dev>
References: <280373@nixpkgs.nixlore.dev> <280373.patch.f5d513c5738e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280373#discussion_r1463976616
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/charybdis.nix b/nixos/modules/services/networking/charybdis.nix
> @@ -81,9 +81,9 @@ in
>          gid = config.ids.gids.ircd;
>        };
>  
> -      systemd.tmpfiles.rules = [
> -        "d ${cfg.statedir} - ${cfg.user} ${cfg.group} - -"
> -      ];
> +      systemd.tmpfiles.settings.${cfg.statedir}.d = {

Missing `10-charybdis`?

```suggestion
      systemd.tmpfiles.settings."10-charybdis".${cfg.statedir}.d = {
```
