From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdk-pixbuf: move out of xserver
Date: Fri, 03 May 2024 21:44:33 +0000
Message-ID: <308539.rc1589748112@nixpkgs.nixlore.dev>
In-Reply-To: <308539@nixpkgs.nixlore.dev>
References: <308539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308539#discussion_r1589748112
X-GitHub-Login: jtojnar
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

It should really be moved to programs, there is no service.
