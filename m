From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.sudo-rs: remove `with lib;`
Date: Wed, 28 Aug 2024 23:30:36 +0000
Message-ID: <338044.rc1735390707@nixpkgs.nixlore.dev>
In-Reply-To: <338044.patch.9dfb6b691d3f@nixpkgs.nixlore.dev>
References: <338044@nixpkgs.nixlore.dev> <338044.patch.9dfb6b691d3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338044#discussion_r1735390707
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sudo-rs.nix b/nixos/modules/security/sudo-rs.nix
> @@ -200,35 +197,35 @@ in
> [...]
>          # so as not to introduce unexpected changes.
> -        (mkOrder 400 (defaultRule { users = [ "root" ]; }))
> +        (lib.mkOrder 400 (defaultRule { users = [ "root" ]; }))
>  
>          # This is ordered to show before (most) other rules, but
> -        # late-enough for a user to `mkBefore` it.
> -        (mkOrder 600 (defaultRule {
> +        # late-enough for a user to `lib.mkBefore` it.

questionable, lean to keep
