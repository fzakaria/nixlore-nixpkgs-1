From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moneydance: init at 2023.3_5064
Date: Fri, 26 Jan 2024 20:22:49 +0000
Message-ID: <283860.rc1468113113@nixpkgs.nixlore.dev>
In-Reply-To: <283860.rc1467036533@nixpkgs.nixlore.dev>
References: <283860@nixpkgs.nixlore.dev> <283860.rc1467036533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283860#discussion_r1468113113
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  in ''
> +    runHook preInstall
> +
> +    mkdir -p $out $out/bin
> +    dpkg -x $src $out
> +    mv $out/opt/Moneydance/lib $out/libexec
> +    rm -rf $out/opt
> +    makeWrapper ${jdk}/bin/java $out/bin/moneydance --add-flags "${flags}"

Looks like you could remove `headless = false`, as it's a work-around and is false by default.

```nix
# TODO(@sternenseemann): gtk3 fails to evaluate in pkgsCross.ghcjs.buildPackages
# which should be fixable, this is a no-rebuild workaround for GHC.
, headless ? stdenv.targetPlatform.isGhcjs
```
