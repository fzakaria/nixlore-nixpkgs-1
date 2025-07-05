From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint: installShellFiles when cross compiling
Date: Sat, 05 Jul 2025 19:42:49 +0000
Message-ID: <422602.rc2187647522@nixpkgs.nixlore.dev>
In-Reply-To: <422602.rc2187188526@nixpkgs.nixlore.dev>
References: <422602@nixpkgs.nixlore.dev> <422602.rc2187188526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422602#discussion_r2187647522
X-GitHub-Login: alyssais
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

Well, my opinion is still that we should avoid the use of emulators wherever possible.
