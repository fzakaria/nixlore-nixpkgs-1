From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint: installShellFiles when cross compiling
Date: Sat, 05 Jul 2025 13:20:19 +0000
Message-ID: <422602.rc2187250498@nixpkgs.nixlore.dev>
In-Reply-To: <422602.rc2187188526@nixpkgs.nixlore.dev>
References: <422602@nixpkgs.nixlore.dev> <422602.rc2187188526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422602#discussion_r2187250498
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/package.nix b/pkgs/by-name/dp/dprint/package.nix
> @@ -50,17 +49,21 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -    '';
> +  postInstall = ''
> +    rm "$out/bin/test-process-plugin"
> +    ${lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
> +      let
> +        emulator = stdenv.hostPlatform.emulator buildPackages;
> +      in
> +      ''

I guess this is the comment https://github.com/NixOS/nixpkgs/issues/308283#issuecomment-2443991607 which makes the case against using emulator.

> Copying the documentation from buildPackages

This reads something like

```
if (canExecute) then
installshellfiles $out/bin/exe ...
else
cp -r ${buildpackages.self}/share $out/share
```

I am now using buildPackages.dprint to generate the completions instead.
