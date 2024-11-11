From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwndbg: use pwntools beta version
Date: Mon, 11 Nov 2024 08:41:13 +0000
Message-ID: <354749.rc1836141427@nixpkgs.nixlore.dev>
In-Reply-To: <354749.patch.4de2b91b1784@nixpkgs.nixlore.dev>
References: <354749@nixpkgs.nixlore.dev> <354749.patch.4de2b91b1784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354749#discussion_r1836141427
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pwndbg/default.nix b/pkgs/development/python-modules/pwndbg/default.nix
> @@ -41,7 +54,7 @@ buildPythonPackage rec {
>      future
>      ipython
>      psutil
> -    pwntools
> +    pwntools-beta

The only think we need to be cautious about is that mixing python library can cause problems. All of these propagate. So if you construct an environment with both pwntools and pwntools-beta this will create a mess. So I am wondering, should we not just bump the pwntools package itself?
