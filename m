From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohttp: fix tests on aarch64-darwin
Date: Mon, 16 Jun 2025 16:34:32 +0000
Message-ID: <417277.rc2150421133@nixpkgs.nixlore.dev>
In-Reply-To: <417277.patch.801c894f1040@nixpkgs.nixlore.dev>
References: <417277@nixpkgs.nixlore.dev> <417277.patch.801c894f1040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417277#discussion_r2150421133
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
> @@ -105,7 +110,8 @@ buildPythonPackage rec {
>      blockbuster
>      freezegun
>      gunicorn
> -    isal
> +    # broken on aarch64-darwin
> +    (if lib.meta.availableOn stdenv.hostPlatform isa-l then isal else null)

I did this to minimize rebuilds.
