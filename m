From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Revert "libfaketime: 0.9.10 -> 0.9.11"
Date: Thu, 05 Jun 2025 16:49:05 +0000
Message-ID: <414065.rc2129300102@nixpkgs.nixlore.dev>
In-Reply-To: <414065.patch.9d2e93716cf2@nixpkgs.nixlore.dev>
References: <414065@nixpkgs.nixlore.dev> <414065.patch.9d2e93716cf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414065#discussion_r2129300102
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfaketime/package.nix b/pkgs/by-name/li/libfaketime/package.nix
> @@ -9,18 +9,26 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "wolfcw";
>      repo = "libfaketime";
>      rev = "v${version}";
> -    sha256 = "sha256-DYRuQmIhQu0CNEboBAtHOr/NnWxoXecuPMSR/UQ/VIQ=";
> +    sha256 =
> +      if stdenv.hostPlatform.isDarwin then

Nit (not blocker): I would have written this (and the next) conditional on the version -- using hostPlatform feels indirect / more difficult to read to me.
