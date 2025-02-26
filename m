From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: remove recommendedZstdSettings, add experimental option
Date: Wed, 26 Feb 2025 11:33:43 +0000
Message-ID: <381678.rc1971428794@nixpkgs.nixlore.dev>
In-Reply-To: <381678.rc1971353666@nixpkgs.nixlore.dev>
References: <381678@nixpkgs.nixlore.dev> <381678.rc1971353666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381678#discussion_r1971428794
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -220,7 +220,7 @@ let
>          gzip_types ${lib.concatStringsSep " " compressMimeTypes};
>        ''}
>  
> -      ${optionalString cfg.recommendedZstdSettings ''
> +      ${optionalString cfg.experimentalZstdSettings ''

Unfortunately there are still issues remaining that haven't been addressed for a while, like https://github.com/tokers/zstd-nginx-module/pull/23. The last release is from 2023 even though the default branch contains an important bug fix. If we aren't properly maintaining the zstd module ourselves either, we also shouldn't recommend it. I've seen on multiple occasions that people mindlessly turn on all our recommended nginx options. There are still [ordering issues if brotli and zstd are enabled](https://github.com/tokers/zstd-nginx-module/pull/44) which are both recommended by our nginx module.
