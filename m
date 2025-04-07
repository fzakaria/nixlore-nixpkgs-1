From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] baikal: init at 0.10.1
Date: Mon, 07 Apr 2025 10:05:03 +0000
Message-ID: <370473.rc2030914769@nixpkgs.nixlore.dev>
In-Reply-To: <370473.patch.30fe7315db90@nixpkgs.nixlore.dev>
References: <370473@nixpkgs.nixlore.dev> <370473.patch.30fe7315db90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370473#discussion_r2030914769
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/baikal.nix b/nixos/modules/services/web-apps/baikal.nix
> @@ -0,0 +1,134 @@
> [...]
> +            return 404;
> +          }
> +
> +          location ~ ^(.+\.php)(.*)$ {
> +            try_files $fastcgi_script_name =404;
> +            include                  ${config.services.nginx.package}/conf/fastcgi_params;
> +            include                  ${config.services.nginx.package}/conf/fastcgi.conf;
> +            fastcgi_split_path_info  ^(.+\.php)(.*)$;

Those two files contain almost the same content. You only need one.
