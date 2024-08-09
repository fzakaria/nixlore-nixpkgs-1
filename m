From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixpkgs-manual: Document `runCommandWith`, refactor `runCommand{,CC,Local}`
Date: Fri, 09 Aug 2024 08:50:49 +0000
Message-ID: <333262.rc1711077661@nixpkgs.nixlore.dev>
In-Reply-To: <333262.rc1710325966@nixpkgs.nixlore.dev>
References: <333262@nixpkgs.nixlore.dev> <333262.rc1710325966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333262#discussion_r1711077661
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/trivial-build-helpers.chapter.md b/doc/build-helpers/trivial-build-helpers.chapter.md
> @@ -49,17 +99,33 @@ By default `runCommand` runs in a stdenv with no compiler environment, whereas [
> [...]
> +:::
>  
> -This works just like `runCommand`. The only difference is that it also provides a C compiler in `buildCommand`'s environment. To minimize your dependencies, you should only use this if you are sure you will need a C compiler as part of running your command.
>  
>  ## `runCommandLocal` {#trivial-builder-runCommandLocal}
>  
> -Variant of `runCommand` that forces the derivation to be built locally, it is not substituted. This is intended for very cheap commands (<1s execution time). It saves on the network round-trip and can speed up a build.
> +`runCommandLocal :: String -> AttrSet -> String -> Derivation`

I put `AttrSet` in there because its type is the input type of `mkDerivation` which would be enormous... and I'm not even sure how to express it.  :sweat_smile:
