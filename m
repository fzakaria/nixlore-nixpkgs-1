From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add option typesHashMaxSize
Date: Wed, 11 Sep 2024 11:14:14 +0000
Message-ID: <341072.rc1754108191@nixpkgs.nixlore.dev>
In-Reply-To: <341072.rc1752904535@nixpkgs.nixlore.dev>
References: <341072@nixpkgs.nixlore.dev> <341072.rc1752904535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341072#discussion_r1754108191
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -896,6 +893,22 @@ in
>            '';
>        };
>  
> +      typesHashMaxSize = mkOption {
> +        type = types.ints.positive;
> +        default = if cfg.defaultMimeTypes == "${pkgs.mailcap}/etc/nginx/mime.types" then 2688 else 1024;

The mime.types file is rarely updated. If it is, the test will show that a change will be required.
