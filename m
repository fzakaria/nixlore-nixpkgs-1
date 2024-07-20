From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-wide: enable LTO on Darwin
Date: Sat, 20 Jul 2024 07:12:45 +0000
Message-ID: <328586.rc1685292940@nixpkgs.nixlore.dev>
In-Reply-To: <328586.patch.d5f637590ec6@nixpkgs.nixlore.dev>
References: <328586@nixpkgs.nixlore.dev> <328586.patch.d5f637590ec6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328586#discussion_r1685292940
X-GitHub-Login: paparodeo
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

still not enabled -- wonder why it is gated on clang.
