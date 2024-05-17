From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plymouth-matrix-theme: init at 0.1.0-unstable-19-02-2017
Date: Fri, 17 May 2024 17:27:18 +0000
Message-ID: <312459.rc1605350538@nixpkgs.nixlore.dev>
In-Reply-To: <312459.patch.faf799b9d200@nixpkgs.nixlore.dev>
References: <312459@nixpkgs.nixlore.dev> <312459.patch.faf799b9d200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312459#discussion_r1605350538
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plymouth-matrix-theme/package.nix b/pkgs/by-name/pl/plymouth-matrix-theme/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out/share/plymouth/themes/matrix
> +    cp * $out/share/plymouth/themes/matrix
> +    find $out/share/plymouth/themes/ -name \*.plymouth -exec sed -i "s@\/usr\/@$out\/@" {} \;
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = unstableGitUpdater;

```
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'nixpkgs-update-script'
         whose name attribute is located at /home/puna/Development/nixpkgs2/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'shellHook' of derivation 'nixpkgs-update-script'

         at /home/puna/Development/nixpkgs2/maintainers/scripts/update.nix:223:3:

          222|   '';
          223|   shellHook = ''
             |   ^
          224|     unset shellHook # do not contaminate nested shells

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: cannot coerce a set to a string
```

Should be
```suggestion
  passthru.updateScript = unstableGitUpdater { };
```
