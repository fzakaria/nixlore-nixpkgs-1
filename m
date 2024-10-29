From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] just: fix cross-compilation
Date: Tue, 29 Oct 2024 04:30:26 +0000
Message-ID: <351032.rc1820067871@nixpkgs.nixlore.dev>
In-Reply-To: <351032.rc1816110381@nixpkgs.nixlore.dev>
References: <351032@nixpkgs.nixlore.dev> <351032.rc1816110381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351032#discussion_r1820067871
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/just/package.nix b/pkgs/by-name/ju/just/package.nix
> @@ -87,16 +83,31 @@ rustPlatform.buildRustPackage rec {
> [...]
> +        ''
> +          mkdir -p $doc/share
> +          cp -r ${buildPackages.just.doc}/share/doc $doc/share
> +        ''
> +    )
> +    + lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
> +      ${just} --man > ./just.1
> +      installManPage ./just.1

We've discussed it a bit here https://github.com/NixOS/nixpkgs/pull/351032, but I don't have a clear opinion on this
