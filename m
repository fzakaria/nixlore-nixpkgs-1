From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z-library-desktop: init at 3.1.0
Date: Mon, 25 Aug 2025 16:01:56 +0000
Message-ID: <399610.rc2298501414@nixpkgs.nixlore.dev>
In-Reply-To: <399610.patch.0576bbbc9ddd@nixpkgs.nixlore.dev>
References: <399610@nixpkgs.nixlore.dev> <399610.patch.0576bbbc9ddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399610#discussion_r2298501414
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/z-/z-library-desktop/package.nix b/pkgs/by-name/z-/z-library-desktop/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    phome=$out/lib/z-library-desktop
> +    mkdir -p $phome
> +    cp -r opt/Z-Library/resources $phome
> +    pushd $phome/resources
> +    asar e app.asar app
> +    rm app.asar
> +    rm -r app/dist/tor # seems useless
> +    ln -s dist app/public

IMO, this and other file manipulation steps should be done in the `buildPhase` and `installPhase` should only copy the result into `$out`
