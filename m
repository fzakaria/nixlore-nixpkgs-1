From: "wiktor-k" <wiktor-k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python31{2,3}Packages.pysequoia: 0.1.26 -> 0.1.28
Date: Fri, 16 May 2025 10:12:06 +0000
Message-ID: <407309.rc2092766252@nixpkgs.nixlore.dev>
In-Reply-To: <407309.rc2090871443@nixpkgs.nixlore.dev>
References: <407309@nixpkgs.nixlore.dev> <407309.rc2090871443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407309#discussion_r2092766252
X-GitHub-Login: wiktor-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysequoia/default.nix b/pkgs/development/python-modules/pysequoia/default.nix
> @@ -5,18 +5,12 @@
> [...]
> -  pcsclite,
>    stdenv,
> -  libiconv,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "pysequoia";
> -  version = "0.1.26";

Okay, phew, it took me a bit to figure out but I did:

```bash
podman run --rm -it -v $PWD:$PWD -w $PWD ghcr.io/nixos/nix
nix-shell -p nix-update
nix-update python3.pkgs.pysequoia
```

and then reviewed what it did (updated hashes), squashed the thing and pushed... fingers crossed it works this time :crossed_fingers:
