From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liba2i: init at 0.6
Date: Sat, 20 Jan 2024 17:25:33 +0000
Message-ID: <282329.rc1460562079@nixpkgs.nixlore.dev>
In-Reply-To: <282329.patch.da5ded987375@nixpkgs.nixlore.dev>
References: <282329@nixpkgs.nixlore.dev> <282329.patch.da5ded987375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282329#discussion_r1460562079
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liba2i/package.nix b/pkgs/by-name/li/liba2i/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace GNUmakefile \
> +      --replace 'SHELL := /usr/bin/env' "" \
> +      --replace '.SHELLFLAGS := -S bash -Eeuo pipefail -c' ""
> +  '';
> +
> +  makeFlags = [
> +    "DESTDIR=$(out)"

```suggestion
    "DESTDIR=${placeholder "out"}"
```

not sure which is preferred tbh but this substitutes it on the Nix side instead of part of Makefile expansion
