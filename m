From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] owmods-cli: Add mono wrap and fix man pages install
Date: Wed, 20 Mar 2024 10:06:34 +0000
Message-ID: <294409.rc1531804707@nixpkgs.nixlore.dev>
In-Reply-To: <294409@nixpkgs.nixlore.dev>
References: <294409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294409#discussion_r1531804707
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/owmods-cli/default.nix b/pkgs/games/owmods-cli/default.nix
> @@ -6,30 +6,36 @@
> [...]
>      pkg-config
>      installShellFiles
> -  ];
> +  ] ++ lib.optional wrapWithMono makeWrapper;
>  
>    buildInputs = [
>      zstd
> +    libsoup

Is `libsoup_3` OK for the package? libsoup 2 is practically deprecated.
