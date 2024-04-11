From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Thu, 11 Apr 2024 14:01:38 +0000
Message-ID: <302136.rc1561074735@nixpkgs.nixlore.dev>
In-Reply-To: <302136.rc1557905783@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev> <302136.rc1557905783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#discussion_r1561074735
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

the files are almost identically, so if you need both, something is wrong in the config. You probably only need fastcgi.conf.

```diff
 ▶ diff ./result/conf/fastcgi_params ./result/conf/fastcgi.conf | cat
--- ./result/conf/fastcgi_params    1970-01-01 01:00:01.000000000 +0100
+++ ./result/conf/fastcgi.conf  1970-01-01 01:00:01.000000000 +0100
@@ -1,4 +1,5 @@

+fastcgi_param  SCRIPT_FILENAME    $document_root$fastcgi_script_name;
 fastcgi_param  QUERY_STRING       $query_string;
 fastcgi_param  REQUEST_METHOD     $request_method;
 fastcgi_param  CONTENT_TYPE       $content_type;
 ```
