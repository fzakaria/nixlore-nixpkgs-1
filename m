From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Workaround gnuabielfv{1,2} support deficiency on Clang
Date: Mon, 21 Jul 2025 08:33:36 +0000
Message-ID: <297425.rc2218524604@nixpkgs.nixlore.dev>
In-Reply-To: <297425.patch.07bce58d9c4c@nixpkgs.nixlore.dev>
References: <297425@nixpkgs.nixlore.dev> <297425.patch.07bce58d9c4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297425#discussion_r2218524604
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -900,12 +901,24 @@ stdenvNoCC.mkDerivation {
> [...]
> -      substituteAll ${./add-clang-cc-cflags-before.sh} $out/nix-support/add-local-cc-cflags-before.sh
> -    ''
> +    + optionalString isClang (
> +      let
> +        hasUnsupportedGnuSuffix = hasPrefix "gnuabielfv" targetPlatform.parsed.abi.name;
> +        clangCompatibleConfig =
> +          if hasUnsupportedGnuSuffix then
> +            replaceStrings [ targetPlatform.parsed.abi.name ] [ "gnu" ] targetPlatform.config

Should we do `removeSuffix` instead, so it's not even possible to accidentally replace something not at the end of the string?

```nix
removeSuffix (removePrefix "gnu" targetPlatform.parsed.abi.name) targetPlatform.config
```
