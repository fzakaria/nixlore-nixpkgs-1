From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix sandboxed build on darwin
Date: Fri, 05 Jul 2024 18:49:47 +0000
Message-ID: <262124.rc1667060294@nixpkgs.nixlore.dev>
In-Reply-To: <262124.patch.97240ea0ac7b@nixpkgs.nixlore.dev>
References: <262124@nixpkgs.nixlore.dev> <262124.patch.97240ea0ac7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262124#discussion_r1667060294
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -131,25 +132,74 @@ let
> [...]
>      # Run test targets that do not require network access.
> -    checkTarget = lib.concatStringsSep " " [
> +    checkTarget = lib.concatStringsSep " " ([
>        "build-js-native-api-tests"
>        "build-node-api-tests"
>        "tooltest"
>        "cctest"
> +    ] ++ lib.optionals (!stdenv.buildPlatform.isDarwin && lib.versionAtLeast version "20") [

We want to run tests on Linux for v18.x, right?
```suggestion
    ] ++ lib.optionals (!stdenv.buildPlatform.isDarwin || lib.versionAtLeast version "20") [
```
