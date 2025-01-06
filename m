From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Mon, 06 Jan 2025 00:53:11 +0000
Message-ID: <369259.rc1903387462@nixpkgs.nixlore.dev>
In-Reply-To: <369259.rc1902237335@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev> <369259.rc1902237335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#discussion_r1903387462
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    makeFlagsArray+=(
> +      "PYTHON_INTERPRETER=${lib.getExe python3Packages.python}"
> +      "SHELL_INTERPRETER=${lib.getExe bash}"
> +      "PREFIX="
> +      "PYTHONDIR=/lib/python${python3Packages.python.pythonVersion}/site-packages"
> +      "DESTDIR=$out"
> +    )
> +  '';

> because one of the flags requires the out environment variable.

That is what [`placeholder`](https://noogle.dev/f/builtins/placeholder) is for.

```nix
makeFlags = [ "DESTDIR=${placeholder "out"}" ]
```

Although, it looks like "normal" practice is to install into a local directory and then move the contents to `$out` in the installPhase?
