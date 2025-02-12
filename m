From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.BioExtAlign: bug fix and add test
Date: Wed, 12 Feb 2025 23:49:44 +0000
Message-ID: <380488.rc1953567308@nixpkgs.nixlore.dev>
In-Reply-To: <380488.patch.ebe61cdf1f3b@nixpkgs.nixlore.dev>
References: <380488@nixpkgs.nixlore.dev> <380488.patch.ebe61cdf1f3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380488#discussion_r1953567308
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kent/package.nix b/pkgs/by-name/ke/kent/package.nix
> @@ -79,7 +79,7 @@ stdenv.mkDerivation rec {
>      mkdir -p $out/bin $out/lib $out/inc
>      cp $HOME/lib/jkOwnLib.a $out/lib
>      cp $HOME/lib/jkweb.a $out/lib
> -    cp $HOME/bin/x86_64/* $out/bin
> +    cp $HOME/bin/${stdenv.hostPlatform.parsed.cpu.name}/* $out/bin

There are other instances of hardcoded `x86_64` in the `buildPhase` above.
