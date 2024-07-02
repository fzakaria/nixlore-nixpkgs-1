From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: handle $sourceRoot that starts with dash
Date: Tue, 02 Jul 2024 14:29:42 +0000
Message-ID: <317106.rc1662644727@nixpkgs.nixlore.dev>
In-Reply-To: <317106.patch.192b17b56937@nixpkgs.nixlore.dev>
References: <317106@nixpkgs.nixlore.dev> <317106.patch.192b17b56937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317106#discussion_r1662644727
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -217,7 +217,11 @@ with pkgs;
> [...]
>        postUnpackHooks+=(_ensureNewerSources)
>        _ensureNewerSources() {
> -        '${findutils}/bin/find' "$sourceRoot" \
> +        local r=$sourceRoot
> +        # Avoid passing option-looking directory to find. The example is diffoscope-269:
> +        #   https://salsa.debian.org/reproducible-builds/diffoscope/-/issues/378
> +        [[ $r == -* ]] && r="./$r"
> +        '${findutils}/bin/find' "$r" \

Isn’t `find` part of the stdenv?
