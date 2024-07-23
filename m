From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfoam-com: init at 2412 (plus 2406)
Date: Tue, 23 Jul 2024 16:26:05 +0000
Message-ID: <329213.rc1688360423@nixpkgs.nixlore.dev>
In-Reply-To: <329213.patch.e1cdf0d0c54b@nixpkgs.nixlore.dev>
References: <329213@nixpkgs.nixlore.dev> <329213.patch.e1cdf0d0c54b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329213#discussion_r1688360423
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/openfoam-com.section.md b/doc/packages/openfoam-com.section.md
> @@ -0,0 +1,26 @@
> [...]
> +```
> +
> +If your extension is an executable, it can be added to `$PATH` as any other executable.
> +
> +If, instead, it's a shared object (`.so`) meant to be loaded by other OpenFOAM binaries, it should be added to `LD_LIBRARY_PATH`:
> +
> +```nix
> +LD_LIBRARY_PATH = lib.strings.concatMapStringsSep ":" (drv: "${drv}/lib") [fooExt];

```suggestion
LD_LIBRARY_PATH = lib.makeLibraryPath [ fooExt ];
```
