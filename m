From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix sandboxed build on darwin
Date: Mon, 01 Jul 2024 10:33:55 +0000
Message-ID: <262124.rc1660836239@nixpkgs.nixlore.dev>
In-Reply-To: <262124.rc1660225774@nixpkgs.nixlore.dev>
References: <262124@nixpkgs.nixlore.dev> <262124.rc1660225774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262124#discussion_r1660836239
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -128,25 +128,71 @@ let
> [...]
>      # Run test targets that do not require network access.
> -    checkTarget = lib.concatStringsSep " " [
> +    checkTarget = lib.concatStringsSep " " ([
>        "build-js-native-api-tests"
>        "build-node-api-tests"
>        "tooltest"
>        "cctest"
> +    ] ++ lib.optionals (lib.versionAtLeast version "20") [

Seems to build fine with checks on Linux, yes. Changed that to check that we are not building v18 on Darwin.
