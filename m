From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xen-guest-agent: 0.3.0 -> 0.4.0-unstable-2024-05-31
Date: Sun, 18 Aug 2024 09:30:16 +0000
Message-ID: <332306.rc1720934312@nixpkgs.nixlore.dev>
In-Reply-To: <332306.patch.1a5d853fee4b@nixpkgs.nixlore.dev>
References: <332306@nixpkgs.nixlore.dev> <332306.patch.1a5d853fee4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332306#discussion_r1720934312
X-GitHub-Login: alyssais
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

Is this for bindgen?  If so, we have rustPlatform.bindgenHook.  (But it was already not in use, so doesn't have to be in scope for this PR.)
