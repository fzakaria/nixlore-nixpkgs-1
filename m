From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/roundcube: update nginx configuration
Date: Sun, 24 Dec 2023 19:46:59 +0000
Message-ID: <276496.rc1435872567@nixpkgs.nixlore.dev>
In-Reply-To: <276496.rc1435869221@nixpkgs.nixlore.dev>
References: <276496@nixpkgs.nixlore.dev> <276496.rc1435869221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276496#discussion_r1435872567
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -148,21 +153,20 @@ in
> [...]
> -                fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
> -                fastcgi_param PATH_INFO       $fastcgi_path_info;
> -
> -                include ${config.services.nginx.package}/conf/fastcgi_params;
> -                include ${pkgs.nginx}/conf/fastcgi.conf;
> -              }
> -            '';
> +              add_header Cache-Control 'public, max-age=604800, must-revalidate';

Yes, tested on my server, all dynamic requests fall into the adjacent block.
