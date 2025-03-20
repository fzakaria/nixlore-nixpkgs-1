From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: 5.0.6 -> 5.0.7
Date: Thu, 20 Mar 2025 13:19:43 +0000
Message-ID: <382365.rc2005628094@nixpkgs.nixlore.dev>
In-Reply-To: <382365.rc2005620220@nixpkgs.nixlore.dev>
References: <382365@nixpkgs.nixlore.dev> <382365.rc2005620220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382365#discussion_r2005628094
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -85,11 +73,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error=int-conversion";
> +
> +  outputs =
> +    [ "out" ]
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [
> +      "man"
> +      "dev"
> +    ];

Yep.
