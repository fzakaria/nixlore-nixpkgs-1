From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] furnace: fix deps after SDL2 migration
Date: Wed, 23 Apr 2025 06:53:32 +0000
Message-ID: <400902.rc2055375585@nixpkgs.nixlore.dev>
In-Reply-To: <400902.patch.224f27a26566@nixpkgs.nixlore.dev>
References: <400902@nixpkgs.nixlore.dev> <400902.patch.224f27a26566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400902#discussion_r2055375585
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/furnace/package.nix b/pkgs/by-name/fu/furnace/package.nix
> @@ -64,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
>        rtmidi
>        SDL2
>        libX11
> +      libGL

Please put this into a `lib.optionals withGL`.

And move the `libX11` above it into the `lib.optionals stdenv.hostPlatform.isLinux` list. Seems like that was commited via staging without taking a closer look at the derivation :s.
