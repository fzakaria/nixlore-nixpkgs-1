From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildGoModule: symlink vendor instead of copying
Date: Sun, 12 Nov 2023 11:01:41 +0000
Message-ID: <266075.rc1390384457@nixpkgs.nixlore.dev>
In-Reply-To: <266075.rc1385610616@nixpkgs.nixlore.dev>
References: <266075@nixpkgs.nixlore.dev> <266075.rc1385610616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266075#discussion_r1390384457
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -167,7 +167,7 @@ let
>          export GOPROXY=file://${goModules}
>        '' else ''
>          rm -rf vendor
> -        cp -r --reflink=auto ${goModules} vendor
> +        ln -s ${goModules} vendor

Reflink might be actually faster then rsync.
