From: "dtsykunov" <dtsykunov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.dgl: init at 1.1.3
Date: Wed, 19 Jun 2024 17:05:03 +0000
Message-ID: <319786.rc1646523447@nixpkgs.nixlore.dev>
In-Reply-To: <319786.rc1644443068@nixpkgs.nixlore.dev>
References: <319786@nixpkgs.nixlore.dev> <319786.rc1644443068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319786#discussion_r1646523447
X-GitHub-Login: dtsykunov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dgl/default.nix b/pkgs/development/python-modules/dgl/default.nix
> @@ -0,0 +1,261 @@
> [...]
> +  withTensorflow ? false,
> +  tensorflow,
> +  torch,
> +  tqdm,
> +}:
> +let
> +  pname = "dgl";
> +  version = "1.1.3";

Because starting from version 2.0.0 dgl requires torchdata package which isn't present in nixpkgs.

I'll go ahead and try to revive this PR:
https://github.com/NixOS/nixpkgs/pull/187779
