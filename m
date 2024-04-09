From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Tue, 09 Apr 2024 15:58:35 +0000
Message-ID: <302136.rc1557905783@nixpkgs.nixlore.dev>
In-Reply-To: <302136.patch.bfad74e57c38@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev> <302136.patch.bfad74e57c38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#discussion_r1557905783
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/firefly-iii.nix b/nixos/tests/firefly-iii.nix
> @@ -0,0 +1,37 @@
> [...]
> +            index = "index.php";
> +            tryFiles = "$uri $uri/ /index.php?$query_string";
> +          };
> +          "~ \.php$".extraConfig = ''
> +            fastcgi_pass unix:${config.services.phpfpm.pools."firefly-iii".socket};
> +            fastcgi_index index.php;
> +            include ${config.services.nginx.package}/conf/fastcgi_params;
> +            include ${pkgs.nginx}/conf/fastcgi.conf;

We only need one, also please use consistently config.services.nginx.package
