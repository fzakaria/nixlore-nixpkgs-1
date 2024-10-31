From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tclPackages.jimlib: init at 0.16.0
Date: Thu, 31 Oct 2024 09:12:53 +0000
Message-ID: <352558.rc1824121773@nixpkgs.nixlore.dev>
In-Reply-To: <352558.r2407424590@nixpkgs.nixlore.dev>
References: <352558@nixpkgs.nixlore.dev> <352558.r2407424590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352558#discussion_r1824121773
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/ji/jimlib/package.nix b/pkgs/development/tcl-modules/by-name/ji/jimlib/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    tclsh ./jimlib.tcl
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/lib/jimlib
> +    cp $src/jimlib.tcl $out/lib/jimlib/jimlib.tcl
> +    cp $src/pkgIndex.tcl $out/lib/jimlib/pkgIndex.tcl
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    install -Dm644 jimlib.tcl $out/lib/jimlib/jimlib.tcl
    install -Dm644 pkgIndex.tcl $out/lib/jimlib/pkgIndex.tcl
    runHook postInstall
  '';
```
