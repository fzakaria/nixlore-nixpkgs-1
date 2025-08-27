From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Wed, 27 Aug 2025 18:46:14 +0000
Message-ID: <415184.rc2305019018@nixpkgs.nixlore.dev>
In-Reply-To: <415184.patch.0fa084b39071@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.patch.0fa084b39071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2305019018
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tk/tkgl/package.nix b/pkgs/by-name/tk/tkgl/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    rev = "45bf16e6c28a070c70fc9a0eb8c47a0b6ff8a2e3";
> +    hash = "sha256-AA5LZGhMTWmTZqI/wtycUYLsUe9BwO3voGMS7vGlCM0=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace Makefile.in \
> +      --replace-fail "install: all install-binaries install-libraries install-doc" \
> +                 "install: all install-binaries"

```suggestion
```
I think it's cleaner to specify `installTargets`.
