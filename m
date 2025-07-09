From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brltty: fix cross-compilation issues
Date: Wed, 09 Jul 2025 12:50:34 +0000
Message-ID: <423545.rc2194956912@nixpkgs.nixlore.dev>
In-Reply-To: <423545.rc2194925478@nixpkgs.nixlore.dev>
References: <423545@nixpkgs.nixlore.dev> <423545.rc2194925478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423545#discussion_r2194956912
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brltty/package.nix b/pkgs/by-name/br/brltty/package.nix
> @@ -82,18 +84,32 @@ stdenv.mkDerivation rec {
> [...]
> +        --replace-fail install-apisoc-directory ""   \
> +        --replace-fail install-api-key ""
> +    ''
> +    + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
> +      # ./configure call itself second time for build platform, if it fail -- it fails silently, make it visible
> +      # (this is not mandatory changing, but make further maintaining easier)
> +      substituteInPlace mk4build \
> +        --replace-warn "--quiet" ""

@LordGrimmauld suggested me replace-warn here, but ok I changed back
