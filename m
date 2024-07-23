From: "razielgn" <razielgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfoam-com: init at 2412 (plus 2406)
Date: Tue, 23 Jul 2024 16:40:48 +0000
Message-ID: <329213.rc1688381818@nixpkgs.nixlore.dev>
In-Reply-To: <329213.rc1688360423@nixpkgs.nixlore.dev>
References: <329213@nixpkgs.nixlore.dev> <329213.rc1688360423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329213#discussion_r1688381818
X-GitHub-Login: razielgn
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

Thanks! I didn't know that.
