From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell-language-server: allow specifying a set of formatters that should be included
Date: Wed, 18 Oct 2023 18:26:14 +0000
Message-ID: <261848.rc1364341642@nixpkgs.nixlore.dev>
In-Reply-To: <261848.patch.77908eaac0b3@nixpkgs.nixlore.dev>
References: <261848@nixpkgs.nixlore.dev> <261848.patch.77908eaac0b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261848#discussion_r1364341642
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix b/pkgs/development/tools/haskell/haskell-language-server/withWrapper.nix
> @@ -27,32 +127,39 @@ let
> [...]
> +    lib.concatMapStringsSep "\n"
> +      (x:
> +        "ln -s ${
> +          tunedHls (getPackages version)
> +        }/bin/haskell-language-server $out/bin/${x}")
> +      (targets version);
> +
> +in stdenv.mkDerivation {

I think this could benefit from the `finalAttrs` pattern because this makes the configuration more discoverable, via the REPL for instance and more composable, you could append to the supportedFormatters via overrideAttrs, whereas it's harder/not possible (to my knowledge) with `override`
