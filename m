From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: add support for netbsd
Date: Tue, 24 Sep 2024 08:54:01 +0000
Message-ID: <344157.rc1772938310@nixpkgs.nixlore.dev>
In-Reply-To: <344157.patch.7c1452d7dc10@nixpkgs.nixlore.dev>
References: <344157@nixpkgs.nixlore.dev> <344157.patch.7c1452d7dc10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344157#discussion_r1772938310
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -307,11 +307,11 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
> [...]
>      # libuuid, slowing down program startup a lot).
>      noldconfigPatch
> -  ] ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform && stdenv.isFreeBSD) [
> +  ] ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform && (stdenv.isFreeBSD || stdenv.hostPlatform.isNetBSD)) [
>      # Cross compilation only supports a limited number of "known good"
>      # configurations. If you're reading this and it's been a long time
>      # since this diff, consider submitting this patch upstream!
> -    ./freebsd-cross.patch

I also made a PR for cpython + freebsd here: https://github.com/python/cpython/pull/124424
