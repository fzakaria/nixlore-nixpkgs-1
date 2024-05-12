From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckstation: 0.1-6292 -> 0.1-6658
Date: Sun, 12 May 2024 21:06:31 +0000
Message-ID: <309064.rc1597713974@nixpkgs.nixlore.dev>
In-Reply-To: <309064.rc1595249685@nixpkgs.nixlore.dev>
References: <309064@nixpkgs.nixlore.dev> <309064.rc1595249685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309064#discussion_r1597713974
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2664,7 +2664,21 @@ with pkgs;
> [...]
>    };
>  
> -  duckstation = qt6Packages.callPackage ../applications/emulators/duckstation { };
> +  duckstation = callPackage ../by-name/du/duckstation/package.nix {
> +    shaderc = shaderc.overrideAttrs (old: {
> +      patches = (old.patches or [ ]) ++ [
> +        (fetchpatch {
> +          url = "file://${duckstation.src}/scripts/shaderc-changes.patch";

Hmm it is not clear from what you are saying, why does `shaderc` needs to get this patch.

- If without the patch `duckstation` is not usable, then I don't think it is too bad if it is not trivial to override the `shaderc` that is eventually used.
- Eitherway, when a user is attempting to override a package, usually they need to read the source code anyway, so I don't think the POLA argument applies here, because if anyway you have to read the source code you won't be "astonished".
- You can still provide the user the ability to override the `shaderc` that is actually used in the package, by defining it in the `passthru`, and use it as so:

```nix
stdenv.mkDerivation(finalAttrs: {
  # ...
  buildInputs = [
    # ...
    finalAttrs.passthru.shaderc
    # ...
  ];
  # ...
  passthru = {
    shaderc = shaderc.overrideAttrs(old: {
      # ...
    });
  };
  # ...
}
```

This way, the user will be able to override it by overriding the `passthru`. Also, if they will use `patches = old.patches + [ (their patches) ];`, they should retain the patches provided by `duckstation`, and the overriding experience will be pleasant IMO.
