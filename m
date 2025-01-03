From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Fri, 03 Jan 2025 23:40:27 +0000
Message-ID: <369259.rc1902238127@nixpkgs.nixlore.dev>
In-Reply-To: <369259.patch.4f4441e5cb04@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev> <369259.patch.4f4441e5cb04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#discussion_r1902238127
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  # The Makefile variables are a big mess, but this combination (and the patches) more or less do what we want
> +  # HACK: Is there a better way to determine PYTHONDIR?
> +  preBuild = ''
> +    makeFlagsArray+=(
> +      "PYTHON_INTERPRETER=${lib.getExe python3Packages.python}"
> +      "SHELL_INTERPRETER=${lib.getExe bash}"
> +      "PREFIX="
> +      "PYTHONDIR=/lib/python${python3Packages.python.pythonVersion}/site-packages"

A [quick search](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20PYTHONDIR&type=code) shows other packages are using `python3Packages.python.sitePackages`, e.g:

https://github.com/NixOS/nixpkgs/blob/c0cb67536bc6dc0e6da7db43d1de100bbe08522e/pkgs/by-name/ha/hamster/package.nix#L55
