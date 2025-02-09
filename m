From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: try to fix ARM build
Date: Sun, 09 Feb 2025 14:50:54 +0000
Message-ID: <377424.rc1948125116@nixpkgs.nixlore.dev>
In-Reply-To: <377424.patch.c4a2699c28f9@nixpkgs.nixlore.dev>
References: <377424@nixpkgs.nixlore.dev> <377424.patch.c4a2699c28f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377424#discussion_r1948125116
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

avxSupport is false on an default stdenv and llama is not usable with avx. We should use the isx86_64 flag.
