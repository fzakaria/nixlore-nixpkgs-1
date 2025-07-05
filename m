From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint: installShellFiles when cross compiling
Date: Sat, 05 Jul 2025 12:17:00 +0000
Message-ID: <422602.rc2187188526@nixpkgs.nixlore.dev>
In-Reply-To: <422602.patch.d4109acb630b@nixpkgs.nixlore.dev>
References: <422602@nixpkgs.nixlore.dev> <422602.patch.d4109acb630b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422602#discussion_r2187188526
X-GitHub-Login: kachick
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

I can't provide a technically accurate answer for this context. However, `emulatorAvailable` seems to be an outdated approach. (I only became aware of [this recently](https://github.com/NixOS/nixpkgs/pull/417959#discussion_r2159219745), within the last few weeks.)

https://github.com/NixOS/nixpkgs/commit/2cf25e711ce4721cdac41ac20d8d153bc3af6acc
