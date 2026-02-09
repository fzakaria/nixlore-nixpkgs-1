From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Mon, 09 Feb 2026 07:09:29 +0000
Message-ID: <388463.rc2780973649@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.5e7df67feab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2780973649
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -29,11 +31,19 @@ let
> [...]
>    inherit (lib.strings) match;
>  
>    cfg = config.services.dovecot2;
> -  dovecotPkg = pkgs.dovecot;
> +  dovecotPkg = cfg.package;
> +  pigeonHolePkg =
> +    if lib.versionAtLeast cfg.package.version "2.4" then
> +      pkgs.dovecot_pigeonhole_2_4

Let's not use the explicitly versioned one.

```suggestion
      pkgs.dovecot_pigeonhole
```
