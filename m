From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/roundcube: update nginx configuration
Date: Fri, 29 Dec 2023 18:40:22 +0000
Message-ID: <276496.rc1438369443@nixpkgs.nixlore.dev>
In-Reply-To: <276496.rc1435869221@nixpkgs.nixlore.dev>
References: <276496@nixpkgs.nixlore.dev> <276496.rc1435869221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276496#discussion_r1438369443
X-GitHub-Login: Ma27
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

Yeah, seems like dynamic stuff goes through index.php (and thus the PHP location), everything else seems cacheable :+1:
