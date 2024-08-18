From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xen-guest-agent: 0.3.0 -> 0.4.0-unstable-2024-05-31
Date: Sun, 18 Aug 2024 16:03:31 +0000
Message-ID: <332306.rc1721009534@nixpkgs.nixlore.dev>
In-Reply-To: <332306.rc1720934312@nixpkgs.nixlore.dev>
References: <332306@nixpkgs.nixlore.dev> <332306.rc1720934312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332306#discussion_r1721009534
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xe/xen-guest-agent/package.nix b/pkgs/by-name/xe/xen-guest-agent/package.nix
> @@ -3,32 +3,31 @@
> [...]
>      llvmPackages.clang
> -    xen-slim.out
> +    pkg-config
>    ];
>  
> +  buildInputs = [ xen-slim ];
> +
> +  env.LIBCLANG_PATH = "${llvmPackages.libclang.lib}/lib";

I'll be honest; I'm not entirely sure of the specifics of the `rustPlatform` conventions. I'll read up on the available documentation and open a PR if we need to remove anything else.
