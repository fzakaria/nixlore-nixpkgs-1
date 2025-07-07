From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pub2nix.generators.linkPackageConfig: set languageVersion for root package
Date: Mon, 07 Jul 2025 13:02:03 +0000
Message-ID: <422970.rc2190011882@nixpkgs.nixlore.dev>
In-Reply-To: <422970.patch.cf57cdeb3b8b@nixpkgs.nixlore.dev>
References: <422970@nixpkgs.nixlore.dev> <422970.patch.cf57cdeb3b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422970#discussion_r2190011882
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/build-dart-application/generators.nix b/pkgs/build-support/dart/build-dart-application/generators.nix
> @@ -71,7 +72,16 @@ let
> [...]
> -          jq --arg name "$packageName" '.packages |= . + [{ name: $name, rootUri: "../", packageUri: "lib/" }]' '${packageConfig}' > "$out"
> +          languageConstraint="${pubspecLock.sdks.dart}"
> +          if [[ "$languageConstraint" =~ ^[[:space:]]*(\^|>=|>)?[[:space:]]*([[:digit:]]+\.[[:digit:]]+)\.[[:digit:]]+.*$ ]]; then
> +            languageVersionJson="\"''${BASH_REMATCH[2]}\""
> +          elif [ "$languageConstraint" = 'any' ]; then
> +            languageVersionJson='null'
> +          else
> +            # https://github.com/dart-lang/pub/blob/68dc2f547d0a264955c1fa551fa0a0e158046494/lib/src/language_version.dart#L106C35-L106C35

```suggestion
            # https://github.com/dart-lang/pub/blob/68dc2f547d0a264955c1fa551fa0a0e158046494/lib/src/language_version.dart#L106
```

I followed this link and was surprised at the empty highlight. Let's just do the whole line.

Also note that on master it's now line 109.
