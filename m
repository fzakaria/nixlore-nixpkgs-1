From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z-library-desktop: init at 3.1.0
Date: Mon, 25 Aug 2025 16:08:47 +0000
Message-ID: <399610.rc2298520351@nixpkgs.nixlore.dev>
In-Reply-To: <399610.patch.0576bbbc9ddd@nixpkgs.nixlore.dev>
References: <399610@nixpkgs.nixlore.dev> <399610.patch.0576bbbc9ddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399610#discussion_r2298520351
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/z-/z-library-desktop/package.nix b/pkgs/by-name/z-/z-library-desktop/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    phome=$out/lib/z-library-desktop
> +    mkdir -p $phome
> +    cp -r opt/Z-Library/resources $phome
> +    pushd $phome/resources
> +    asar e app.asar app

Shouldn't we pack it back into `.asar`? The output is a bit noisy with the unpacked files and it may be slightly faster for electron to load it all from a single file.
