From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: Fix withSecure regression
Date: Thu, 31 Oct 2024 02:15:49 +0000
Message-ID: <352298.rc1823691739@nixpkgs.nixlore.dev>
In-Reply-To: <352298.rc1823212378@nixpkgs.nixlore.dev>
References: <352298@nixpkgs.nixlore.dev> <352298.rc1823212378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352298#discussion_r1823691739
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/less/package.nix b/pkgs/by-name/le/less/package.nix
> @@ -32,11 +32,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    [
> +      "--sysconfdir=/etc" # Look for 'sysless' in /etc
> +      (lib.withFeatureAs true "regex" "pcre2")
> +    ]
> +    # Normally we should add `lib.withFeature withSecure "secure"` to configureFlags,
> +    # but `--without-secure` does not work as expected in less-668, it enables secure
> +    # mode instead, so only add `--with-secure` if enabled.
> +    ++ lib.optional withSecure "--with-secure";

Done.
