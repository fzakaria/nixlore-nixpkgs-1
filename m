From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayneko: init at 0-unstable-2024-03-29
Date: Wed, 26 Jun 2024 20:12:33 +0000
Message-ID: <322642.rc1655459624@nixpkgs.nixlore.dev>
In-Reply-To: <322642.rc1654963948@nixpkgs.nixlore.dev>
References: <322642@nixpkgs.nixlore.dev> <322642.rc1654963948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322642#discussion_r1655459624
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayneko/package.nix b/pkgs/by-name/wa/wayneko/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    repo = "wayneko";
> +    rev = "c1919dc3a7e610d30e4c06efaa5af85941f27d86";
> +    hash = "sha256-2cbEcDK6WZPe4HvY1pxmZVyDAj617VP1l0Gn7uSlNaE=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace Makefile \
> +      --replace-warn -Werror ""

Is there some guidance about the `--replace` variants somewhere? My reasoning for `warn` here is that even if this replace fails it isn't going to affect the package in any way. At most it's going to fail to build. Using `fail` here can prevent automatic updates for no actual benefit.

On the other hand, if I was for example replacing a hardcoded path of a runtime dependency I would use `--replace-fail`, because a failed replace would silently produce a broken package.
