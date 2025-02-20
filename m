From: "razielgn" <razielgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfoam-com: init at 2412 (plus 2406)
Date: Thu, 20 Feb 2025 16:38:14 +0000
Message-ID: <329213.rc1963959465@nixpkgs.nixlore.dev>
In-Reply-To: <329213.rc1963930240@nixpkgs.nixlore.dev>
References: <329213@nixpkgs.nixlore.dev> <329213.rc1963930240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329213#discussion_r1963959465
X-GitHub-Login: razielgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/openfoam-com.section.md b/doc/packages/openfoam-com.section.md
> @@ -0,0 +1,26 @@
> [...]
> +
> +If your extension is an executable, it can be added to `$PATH` as any other executable.
> +
> +If, instead, it's a shared object (`.so`) meant to be loaded by other OpenFOAM binaries, it should be added to `LD_LIBRARY_PATH`:
> +
> +```nix
> +LD_LIBRARY_PATH = lib.makeLibraryPath [fooExt];
> +```

I guess this would go into the `withExtensions` part that you suggested above? Is it ok to add a field in mkExtension to signal bin or .so?
