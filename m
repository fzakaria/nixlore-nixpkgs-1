From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] evcxr: 0.17.0 -> 0.19.0
Date: Thu, 08 May 2025 09:07:46 +0000
Message-ID: <402167.rc2079241860@nixpkgs.nixlore.dev>
In-Reply-To: <402167.rc2072424277@nixpkgs.nixlore.dev>
References: <402167@nixpkgs.nixlore.dev> <402167.rc2072424277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402167#discussion_r2079241860
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/evcxr/default.nix b/pkgs/development/interpreters/evcxr/default.nix
> @@ -55,6 +69,7 @@ rustPlatform.buildRustPackage rec {
>              lib.makeBinPath [
>                cargo
>                gcc
> +              mold # fix fatal error: "unknown command line option: -run"

Yes and this is not about backports: you may end up with evcxr from unstable because your channel/flake/whatever for your user env uses unstable whereas your system is running 24.11. In cases like this (or me reviewing this on a 24.11 system) you may end up with a combination of evcxr 0.19 and rustc that's old enough to not support edition 2024.

Hence, the suggestion is relatively easy: we already inject stuff into the PATH of evcxr (cargo amonst others). Just add rustc there as well.
