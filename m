From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/privatebin: init module & privatebin: init at 1.7.4
Date: Thu, 26 Sep 2024 13:16:42 +0000
Message-ID: <344014.rc1777062784@nixpkgs.nixlore.dev>
In-Reply-To: <344014.rc1773439254@nixpkgs.nixlore.dev>
References: <344014@nixpkgs.nixlore.dev> <344014.rc1773439254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344014#discussion_r1777062784
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/privatebin.nix b/nixos/modules/services/web-apps/privatebin.nix
> @@ -0,0 +1,228 @@
> [...]
> +            group = group;
> +            mode = "0750";
> +            user = user;
> +          };
> +        });
> +
> +    users = {
> +      users = lib.mkIf (user == defaultUser) {

> Okay, so it doesn't work because php-fpm has to run as root currently.

So we have a php-fpm module. Is it possible to use that instead?
