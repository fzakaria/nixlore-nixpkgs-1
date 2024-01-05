From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: fix webui if no custom webui is specified
Date: Fri, 05 Jan 2024 18:53:45 +0000
Message-ID: <278975.rc1443267640@nixpkgs.nixlore.dev>
In-Reply-To: <278975.patch.82723d049447@nixpkgs.nixlore.dev>
References: <278975@nixpkgs.nixlore.dev> <278975.patch.82723d049447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278975#discussion_r1443267640
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -508,9 +509,7 @@ in
>          px ${cfg.settings.script-torrent-done-filename} -> &@{dirs},
>        ''}
>  
> -      ${optionalString (cfg.webHome != null) ''
> -        r ${cfg.webHome}/**,
> -      ''}
> +      r ${cfg.webHome}/**,

Related to previous suggestion: this wouldn't need to be changed.
