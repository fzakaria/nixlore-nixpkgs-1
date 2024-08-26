From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{mautrix,matrix-nio}: add `withOlm` flags
Date: Mon, 26 Aug 2024 14:02:55 +0000
Message-ID: <336901.rc1731298350@nixpkgs.nixlore.dev>
In-Reply-To: <336901.rc1731099515@nixpkgs.nixlore.dev>
References: <336901@nixpkgs.nixlore.dev> <336901.rc1731099515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336901#discussion_r1731298350
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mautrix/default.nix b/pkgs/development/python-modules/mautrix/default.nix
> @@ -37,19 +39,20 @@ buildPythonPackage rec {
> [...]
> +      aiohttp
> +      attrs
> +      yarl
> +    ]
> +    ++ lib.optionals withOlm [
>        python-olm
>        unpaddedbase64
>        pycryptodome

Or is the idea that the `optional-dependencies` would still be there but the `withOlm` flag would gate the tests? That would mean that downstream consumers could forget to enable it and be using untested functionality, but I guess there’s unlikely to be new ones added.
