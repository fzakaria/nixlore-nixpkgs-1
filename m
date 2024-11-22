From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Fri, 22 Nov 2024 22:08:45 +0000
Message-ID: <355053.rc1854784639@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1854684350@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1854684350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1854784639
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
> @@ -132,22 +138,61 @@ in
> [...]
>  
>              nativeBuildInputs = [
> -              prefetch-yarn-deps
> +              (
> +                {
> +                  "1" = prefetch-yarn-deps;
> +                  "3" = yarn-berry_3;
> +                  "4" = yarn-berry_4;

I added it at the package level, because this is where we would do our update
