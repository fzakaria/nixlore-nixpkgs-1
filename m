From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spades: mark broken for darwin
Date: Wed, 03 Jul 2024 22:35:53 +0000
Message-ID: <324428.rc1664881814@nixpkgs.nixlore.dev>
In-Reply-To: <324428.patch.8573cefc90b2@nixpkgs.nixlore.dev>
References: <324428@nixpkgs.nixlore.dev> <324428.patch.8573cefc90b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324428#discussion_r1664881814
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spades/package.nix b/pkgs/by-name/sp/spades/package.nix
> @@ -69,6 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
>        "x86_64-darwin"
>      ];
>      maintainers = with lib.maintainers; [ bzizou ];
> -    broken = stdenv.hostPlatform.isMusl;
> +    broken = stdenv.hostPlatform.isMusl && stdenv.isDarwin;

This is wrong. It should have been `||` instead of `&&`
