From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: enable LTO on Darwin
Date: Sat, 20 Jul 2024 07:30:04 +0000
Message-ID: <328586.rc1685297770@nixpkgs.nixlore.dev>
In-Reply-To: <328586.rc1685292940@nixpkgs.nixlore.dev>
References: <328586@nixpkgs.nixlore.dev> <328586.rc1685292940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328586#discussion_r1685297770
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wolfssl/default.nix b/pkgs/development/libraries/wolfssl/default.nix
> @@ -10,7 +10,7 @@
>  # requiring to build a special variant for that software. Example: 'haproxy'
>  , variant ? "all"
>  , extraConfigureFlags ? []
> -, enableLto ? !(stdenv.isDarwin || stdenv.hostPlatform.isStatic || stdenv.cc.isClang)
> +, enableLto ? !(stdenv.hostPlatform.isStatic || stdenv.cc.isClang)

I don’t know, which is why I left that part of the condition in place. If the clang part is resolved, then Darwin should just work.
