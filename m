From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/filesender: init
Date: Fri, 19 Apr 2024 16:39:33 +0000
Message-ID: <305132.rc1572644152@nixpkgs.nixlore.dev>
In-Reply-To: <305132.patch.d58b11c1e0ae@nixpkgs.nixlore.dev>
References: <305132@nixpkgs.nixlore.dev> <305132.patch.d58b11c1e0ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305132#discussion_r1572644152
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filesender.nix b/nixos/modules/services/web-apps/filesender.nix
> @@ -0,0 +1,403 @@
> [...]
> +              fastcgi_split_path_info  ^(.+\.php)(/.+)$;
> +              fastcgi_pass  unix:${fpm.socket};
> +              include ${pkgs.nginx}/conf/fastcgi.conf;
> +              fastcgi_intercept_errors on;
> +              fastcgi_param PATH_INFO       $fastcgi_path_info;
> +              fastcgi_param SCRIPT_FILENAME $document_root$fastcgi_script_name;
> +            '';
> +          };

I'm no expert, but this feels like it could conflict with other PHP software, no?
