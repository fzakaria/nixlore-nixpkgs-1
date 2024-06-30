From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodejs: fix sandboxed build on darwin
Date: Sun, 30 Jun 2024 17:54:21 +0000
Message-ID: <262124.rc1660225774@nixpkgs.nixlore.dev>
In-Reply-To: <262124.patch.97240ea0ac7b@nixpkgs.nixlore.dev>
References: <262124@nixpkgs.nixlore.dev> <262124.patch.97240ea0ac7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262124#discussion_r1660225774
X-GitHub-Login: aduh95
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

It seems to be Darwin-specific, no? If so, could we skip it only for 18.x on Darwin?
