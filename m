From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tauon: 7.9.0 -> 8.0.1
Date: Sat, 10 May 2025 13:09:32 +0000
Message-ID: <405753.rc2083141395@nixpkgs.nixlore.dev>
In-Reply-To: <405753.patch.c223facf3ad0@nixpkgs.nixlore.dev>
References: <405753@nixpkgs.nixlore.dev> <405753.patch.c223facf3ad0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405753#discussion_r2083141395
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysdl3/default.nix b/pkgs/development/python-modules/pysdl3/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +  };
> +
> +  postUnpack = ''
> +    cp ${docfile} source/sdl3/__doc__.py
> +  '';
> +
> +  patches = [
> +    ./no-network-requests.patch

This patch is rather big, I'm a bit worried about maintenance.

It seems to remove all code related to auto-downloading of custom binaries which, in my opinion, is problematic: someone might want to use the custom libs during development instead of the hardcoded ones from nixpkgs. Ideally we would use the libs from nixpkgs when building derivations and let the package download them for itself if someone uses it outside of nixpkgs. Perhaps it's possible to set the env variables as described [here](https://pysdl3.readthedocs.io/en/latest/install.html#the-environment-variable-method) in a setup hook and avoid patching so much?
