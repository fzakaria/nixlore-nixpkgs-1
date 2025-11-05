From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wild: init at 0.7.0
Date: Wed, 05 Nov 2025 14:32:51 +0000
Message-ID: <414558.rc2494786258@nixpkgs.nixlore.dev>
In-Reply-To: <414558.rc2491317942@nixpkgs.nixlore.dev>
References: <414558@nixpkgs.nixlore.dev> <414558.rc2491317942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414558#discussion_r2494786258
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -335,6 +335,25 @@ rec {
> [...]
> +      let
> +        bintools = stdenv.cc.bintools.override {
> +          extraBuildCommands = ''
> +            wrap ld.wild ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.wild}/bin/wild
> +            wrap ${stdenv.cc.bintools.targetPrefix}ld.wild ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.wild}/bin/wild
> +            wrap ${stdenv.cc.bintools.targetPrefix}ld ${../build-support/bintools-wrapper/ld-wrapper.sh} ${pkgs.buildPackages.wild}/bin/wild
> +          '';
> +        };

@wolfgangwalther just to be clear my point was not tiny/big package, but that it feels a bit weird for me to have `pkgs/by-name/wild-unwrapped` by the main thing, and `pkgs/by-name/wild` by the wrapper.

If `mold` has already crossed the Rubicon from `-unwrapped` to `-wrapped`, then I highly support `wild` doing that too.
