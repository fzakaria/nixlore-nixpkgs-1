From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: try to fix ARM build
Date: Sun, 09 Feb 2025 14:53:30 +0000
Message-ID: <377424.rc1948125785@nixpkgs.nixlore.dev>
In-Reply-To: <377424.rc1948125116@nixpkgs.nixlore.dev>
References: <377424@nixpkgs.nixlore.dev> <377424.rc1948125116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377424#discussion_r1948125785
X-GitHub-Login: FliegendeWurst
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

If it is not usable at all, there should be an assert and the platform list updated to x86_64-only
