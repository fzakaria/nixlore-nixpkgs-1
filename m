From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Fri, 22 Nov 2024 21:18:25 +0000
Message-ID: <355053.rc1854684350@nixpkgs.nixlore.dev>
In-Reply-To: <355053.patch.aef15357994b@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.patch.aef15357994b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1854684350
X-GitHub-Login: winterqt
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

Or maybe the comment should go here. (Or we can just explicitly pin versions right here.)
