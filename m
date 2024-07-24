From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayneko: init at 0-unstable-2024-03-29
Date: Wed, 24 Jul 2024 15:48:14 +0000
Message-ID: <322642.rc1690054980@nixpkgs.nixlore.dev>
In-Reply-To: <322642.rc1654963948@nixpkgs.nixlore.dev>
References: <322642@nixpkgs.nixlore.dev> <322642.rc1654963948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322642#discussion_r1690054980
X-GitHub-Login: Aleksanaa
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

IMO `--replace-fail` should be used in all situations when the code to be patched is definite
