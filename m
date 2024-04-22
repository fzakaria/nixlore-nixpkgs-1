From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mmtf-cpp: add darwin support
Date: Mon, 22 Apr 2024 14:04:39 +0000
Message-ID: <305474.rc1574816311@nixpkgs.nixlore.dev>
In-Reply-To: <305474.rc1573641182@nixpkgs.nixlore.dev>
References: <305474@nixpkgs.nixlore.dev> <305474.rc1573641182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305474#discussion_r1574816311
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/mmtf-cpp/default.nix b/pkgs/development/libraries/science/chemistry/mmtf-cpp/default.nix
> @@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
>      description = "A library of exchange-correlation functionals with arbitrary-order derivatives";
>      homepage = "https://github.com/rcsb/mmtf-cpp";
>      license = licenses.mit;
> -    platforms = platforms.linux;
> +    platforms = platforms.unix;

Since the package has no platform-specific features and is built with platform-independent tools, I expect it to work well on other UNIX systems.
If it doesn't work, we shouldn't care.

I don't know if it is documented or if there is a common consensus among the committers, but the tier of the systems can be found here.
https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md
