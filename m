From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lp_solve: fix cross-compilation
Date: Mon, 23 Jun 2025 16:47:03 +0000
Message-ID: <419322.rc2162048850@nixpkgs.nixlore.dev>
In-Reply-To: <419322.patch.c598b213019b@nixpkgs.nixlore.dev>
References: <419322@nixpkgs.nixlore.dev> <419322.patch.c598b213019b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419322#discussion_r2162048850
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/lp_solve/default.nix b/pkgs/applications/science/math/lp_solve/default.nix
> @@ -23,6 +25,9 @@ stdenv.mkDerivation rec {
>      ]
>      ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
>        autoSignDarwinBinariesHook
> +    ]
> +    ++ [
> +      binutils

optional: How about moving this just after `nativeBuildInputs = ` instead?
