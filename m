From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hplip: 3.24.4 -> 3.25.2
Date: Sat, 10 May 2025 17:48:05 +0000
Message-ID: <405774.rc2083256268@nixpkgs.nixlore.dev>
In-Reply-To: <405774.patch.34a65cfa85db@nixpkgs.nixlore.dev>
References: <405774@nixpkgs.nixlore.dev> <405774.patch.34a65cfa85db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405774#discussion_r2083256268
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
> @@ -161,8 +161,11 @@ python3Packages.buildPythonApplication {
> [...]
>      # https://github.com/NixOS/nixpkgs/issues/44230
>      substituteInPlace createPPD.sh \
> -      --replace ppdc "${cups}/bin/ppdc" \
> -      --replace "gzip -c" "gzip -cn"
> +      --replace-fail ppdc "${cups}/bin/ppdc" \
> +      --replace-fail "gzip -c" "gzip -cn"
> +
> +    substituteInPlace Makefile.am \

Instead of substituting the environment variable in the source, it should be added to `makeFlags` below.
