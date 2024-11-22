From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tclPackages.jimlib: init at 0.16.0
Date: Fri, 22 Nov 2024 09:55:32 +0000
Message-ID: <352558.rc1853651383@nixpkgs.nixlore.dev>
In-Reply-To: <352558.r2454012603@nixpkgs.nixlore.dev>
References: <352558@nixpkgs.nixlore.dev> <352558.r2454012603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352558#discussion_r1853651383
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/ji/jimlib/package.nix b/pkgs/development/tcl-modules/by-name/ji/jimlib/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    tclsh ./jimlib.tcl
> +    runHook postCheck
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -Dm644 jimlib.tcl $out/lib/jimlib/jimlib.tcl
> +    install -Dm644 pkgIndex.tcl $out/lib/jimlib/pkgIndex.tcl

Nit
```suggestion
    install -Dm644 jimlib.tcl pkgIndex.tcl -t $out/lib/jimlib
```
