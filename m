From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildOctavePackage: add passthru tests
Date: Sat, 07 Jun 2025 19:29:38 +0000
Message-ID: <411718.rc2134102798@nixpkgs.nixlore.dev>
In-Reply-To: <411718.rc2134073621@nixpkgs.nixlore.dev>
References: <411718@nixpkgs.nixlore.dev> <411718.rc2134073621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411718#discussion_r2134102798
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/build-octave-package.nix b/pkgs/development/interpreters/octave/build-octave-package.nix
> @@ -82,63 +89,64 @@ let
> [...]
> -in
> -stdenv.mkDerivation (
> -  {
> -    packageName = "${fullLibName}";
> -    # The name of the octave package ends up being
> -    # "octave-version-package-version"
> -    name = "${octave.pname}-${octave.version}-${fullLibName}";
> +  self = stdenv.mkDerivation (

from op:

> While the `self` approach here works, this builder ought to be refactored to use `lib.extendMkDerivation` instead, but I leave that for the octave maintainers.
