From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] balatro: init at 1.0.1n, lovely-injector: init at 0.6.0
Date: Sun, 01 Sep 2024 22:51:03 +0000
Message-ID: <338610.rc1740208218@nixpkgs.nixlore.dev>
In-Reply-To: <338610.patch.24c766e018f1@nixpkgs.nixlore.dev>
References: <338610@nixpkgs.nixlore.dev> <338610.patch.24c766e018f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338610#discussion_r1740208218
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  buildPhase = ''
> +    runHook preBuild
> +    mkdir -p $out/share/{applications,icons}
> +
> +    # "Patch" game and extract icon
> +    tmpdir=$(mktemp -d)
> +    7z x ${balatroExe} -o$tmpdir -y
> +    patch $tmpdir/globals.lua < $src/globals.patch

```suggestion
    patch $tmpdir/globals.lua -i ${./globals.patch}
```

also this needs a comment to explain why we're doing this
