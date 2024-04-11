From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Thu, 11 Apr 2024 06:17:41 +0000
Message-ID: <302136.rc1560484059@nixpkgs.nixlore.dev>
In-Reply-To: <302136.rc1557905783@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev> <302136.rc1557905783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#discussion_r1560484059
X-GitHub-Login: savyajha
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

If I don't use both here the test fails. I've switched it to use `config.services.nginx.package` everywhere.
