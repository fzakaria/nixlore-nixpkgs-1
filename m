From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: 2.26.0 -> 2.28.0
Date: Wed, 30 Apr 2025 14:07:56 +0000
Message-ID: <402317.rc2068745419@nixpkgs.nixlore.dev>
In-Reply-To: <402317.rc2068741033@nixpkgs.nixlore.dev>
References: <402317@nixpkgs.nixlore.dev> <402317.rc2068741033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402317#discussion_r2068745419
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/local-ai/package.nix b/pkgs/by-name/lo/local-ai/package.nix
> @@ -28,11 +29,11 @@
>    # https://github.com/NixOS/rfcs/pull/169
>  
>    # CPU extensions
> -  enable_avx ? true,
> -  enable_avx2 ? true,
> +  enable_avx ? stdenv.hostPlatform.isx86_64,

Ah, I remember my last PR about this: https://github.com/NixOS/nixpkgs/pull/377424#discussion_r1948125116

Still I think it would be good to make this more explicit.
