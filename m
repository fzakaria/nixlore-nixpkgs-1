From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 11:43:38 +0000
Message-ID: <346043.rc1786080951@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.8f8e240965a7@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.8f8e240965a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786080951
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix b/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix
> @@ -0,0 +1,90 @@
> [...]
> +        stdenvNoCC
> +      else if attrsFixed.noBootstrap or false then
> +        stdenv
> +      else
> +        bootstrapStdenv;
> +  in
> +  stdenv'.mkDerivation (
> +    lib.flip lib.extends attrs' (

I think putting this big body expression in a variable to avoid the `lib.flip` thunk might be better for eval perf (and perhaps more readable).
