From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/privatebin: init module & privatebin: init at 1.7.4
Date: Thu, 26 Sep 2024 15:25:34 +0000
Message-ID: <344014.rc1777314221@nixpkgs.nixlore.dev>
In-Reply-To: <344014.rc1773439254@nixpkgs.nixlore.dev>
References: <344014@nixpkgs.nixlore.dev> <344014.rc1773439254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344014#discussion_r1777314221
X-GitHub-Login: savyajha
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

We are using that @Aleksanaa. It's a limitation of the current `php-fpm` module. You can have a look at how it's defined [here](https://github.com/NixOS/nixpkgs/blob/759537f06e6999e141588ff1c9be7f3a5c060106/nixos/modules/services/web-servers/phpfpm/default.nix#L251C5-L251C32)
