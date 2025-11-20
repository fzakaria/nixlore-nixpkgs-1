From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: 5.13 -> 6.0-alpha.3
Date: Thu, 20 Nov 2025 06:52:00 +0000
Message-ID: <370839.rc2544567925@nixpkgs.nixlore.dev>
In-Reply-To: <370839.rc2543888945@nixpkgs.nixlore.dev>
References: <370839@nixpkgs.nixlore.dev> <370839.rc2543888945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370839#discussion_r2544567925
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jabref/package.nix b/pkgs/by-name/ja/jabref/package.nix
> @@ -92,62 +118,96 @@ stdenv.mkDerivation rec {
> [...]
> -      --add-flags "$DEFAULT_JVM_OPTS"
> +    for bin in jabgui jabkit jabsrv-cli; do
> +      DEFAULT_JVM_OPTS=$(sed -n -E "s/^DEFAULT_JVM_OPTS='(.*)'$/\1/p" $out/bin/$bin | sed -e 's/"//g')
> +      MODULE_PATH=$(sed -n -E 's/^MODULE_PATH=(.*)$/\1/p' $out/bin/$bin | sed -e "s|\$APP_HOME|$out|g")
> +      MODULE=$(sed -n -E 's/\s*--module (.*) \\/\1/p' $out/bin/$bin)
> +      rm $out/bin/$bin*
> +
> +      # put this in postFixup because some gappsWrapperArgs are generated in gappsWrapperArgsHook in preFixup

No, we need to use gappsWrapperArgs so we use it after it's generated.
