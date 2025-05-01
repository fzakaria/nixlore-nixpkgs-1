From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: try to fix ARM build
Date: Thu, 01 May 2025 08:27:21 +0000
Message-ID: <377424.rc2069985764@nixpkgs.nixlore.dev>
In-Reply-To: <377424.rc1948125116@nixpkgs.nixlore.dev>
References: <377424@nixpkgs.nixlore.dev> <377424.rc1948125116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377424#discussion_r2069985764
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/local-ai/package.nix b/pkgs/by-name/lo/local-ai/package.nix
> @@ -27,11 +27,11 @@
>    # https://github.com/NixOS/rfcs/pull/169
>  
>    # CPU extensions
> -  enable_avx ? true,
> -  enable_avx2 ? true,
> +  enable_avx ? stdenv.hostPlatform.avxSupport,

I will add a comment with next version update.
