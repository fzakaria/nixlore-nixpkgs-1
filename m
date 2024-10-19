From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rdkafka: switch to cmake, split outputs, remove static library from non-static targets, fix static build
Date: Sat, 19 Oct 2024 08:30:20 +0000
Message-ID: <349725.rc1807245010@nixpkgs.nixlore.dev>
In-Reply-To: <349725.patch.e9c57f8a3105@nixpkgs.nixlore.dev>
References: <349725@nixpkgs.nixlore.dev> <349725.patch.e9c57f8a3105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349725#discussion_r1807245010
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/rdkafka/default.nix b/pkgs/development/php-packages/rdkafka/default.nix
> @@ -18,7 +18,7 @@ buildPecl {
>  
>    postPhpize = ''
>      substituteInPlace configure \
> -      --replace 'SEARCH_PATH="/usr/local /usr"' 'SEARCH_PATH=${rdkafka}'
> +      --replace 'SEARCH_PATH="/usr/local /usr"' 'SEARCH_PATH=${rdkafka.dev}'

```suggestion
      --replace-fail 'SEARCH_PATH="/usr/local /usr"' 'SEARCH_PATH=${rdkafka.dev}'
```
