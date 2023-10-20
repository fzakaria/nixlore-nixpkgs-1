From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] catboost: adding option to build R library
Date: Fri, 20 Oct 2023 03:52:55 +0000
Message-ID: <261410.rc1366425539@nixpkgs.nixlore.dev>
In-Reply-To: <261410@nixpkgs.nixlore.dev>
References: <261410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261410#discussion_r1366425539
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catboost/default.nix b/pkgs/development/libraries/catboost/default.nix
> @@ -79,24 +97,45 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
>    installPhase = ''
>      runHook preInstall
> -
> +  '' + lib.optionalString (!rLibrary) ''
>      mkdir $dev
>      cp -r catboost $dev
>      install -Dm555 catboost/app/catboost -t $out/bin

```suggestion
    mkdir $dev
    cp -r catboost $dev
  '' + lib.optionalString (!rLibrary) ''
    install -Dm555 catboost/app/catboost -t $out/bin
```
I guess the python library is not built with `rLibrary=true; pythonSupport=true;`.

I think the installPhase will need to be reconstructed later.
