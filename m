From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zellij: 0.40.1 -> 0.41.1
Date: Thu, 07 Nov 2024 10:57:52 +0000
Message-ID: <353630.rc1832477895@nixpkgs.nixlore.dev>
In-Reply-To: <353630.rc1832466146@nixpkgs.nixlore.dev>
References: <353630@nixpkgs.nixlore.dev> <353630.rc1832466146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353630#discussion_r1832477895
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zellij/default.nix b/pkgs/tools/misc/zellij/default.nix
> @@ -30,11 +31,19 @@ rustPlatform.buildRustPackage rec {
>      mandown
>      installShellFiles
>      pkg-config
> +    (lib.getDev curl)

So that cargo finds curl, using pkg-config. Without this, it doesn't.
