From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/caddy: validate config on build by default
Date: Sun, 16 Feb 2025 01:09:10 +0000
Message-ID: <380894.rc1957219249@nixpkgs.nixlore.dev>
In-Reply-To: <380894.rc1957115013@nixpkgs.nixlore.dev>
References: <380894@nixpkgs.nixlore.dev> <380894.rc1957115013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380894#discussion_r1957219249
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -53,17 +53,20 @@ let
>            ${concatMapStringsSep "\n" mkVHostConf virtualHosts}
>          '';
>  
> +        nativeCaddy = lib.getExe pkgs.buildPackages.caddy;

well that's an good argument i would say ... in this case nativeBuildInputs it is!!!

I still would remove the if statement at the end as we do use nativeBuildInputs ...

PS: who is the package maintainer, I can not determain that :/ (its neither in `ci/OWNERS` nor defined in the module)
