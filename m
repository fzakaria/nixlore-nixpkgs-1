From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdk-pixbuf: move out of xserver
Date: Sat, 08 Jun 2024 19:26:59 +0000
Message-ID: <308539.rc1632095936@nixpkgs.nixlore.dev>
In-Reply-To: <308539.rc1589748112@nixpkgs.nixlore.dev>
References: <308539@nixpkgs.nixlore.dev> <308539.rc1589748112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308539#discussion_r1632095936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gdk-pixbuf.nix b/nixos/modules/services/desktops/gdk-pixbuf.nix
> @@ -1,16 +1,20 @@
> [...]
> -    extraLoaders = lib.unique (cfg.modulePackages);
> +    extraLoaders = lib.unique cfg.modulePackages;
>    };
>  in
>  
>  {
> +  imports = [
> +    (lib.mkRenamedOptionModule [ "services" "xserver" "gdk-pixbuf" ] [ "services" "gdk-pixbuf" ])

good idea, done
