From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix sandboxed build on darwin
Date: Sat, 06 Jul 2024 15:34:29 +0000
Message-ID: <262124.rc1667383284@nixpkgs.nixlore.dev>
In-Reply-To: <262124.rc1667060294@nixpkgs.nixlore.dev>
References: <262124@nixpkgs.nixlore.dev> <262124.rc1667060294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262124#discussion_r1667383284
X-GitHub-Login: tie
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

Oops 😅
Fixed.
