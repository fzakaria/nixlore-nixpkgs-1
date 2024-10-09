From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qubes-vmm-xen: init at 4.19.0-5, qubes-seabios: init at 4.0.2
Date: Wed, 09 Oct 2024 09:57:39 +0000
Message-ID: <341429.rc1793229719@nixpkgs.nixlore.dev>
In-Reply-To: <341429.rc1792265234@nixpkgs.nixlore.dev>
References: <341429@nixpkgs.nixlore.dev> <341429.rc1792265234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341429#discussion_r1793229719
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/qubes-seabios/package.nix b/pkgs/by-name/qu/qubes-seabios/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +      config,
> +      target ? "",
> +      outBin,
> +      name,
> +    }:
> +    stdenv.mkDerivation {
> +      inherit version;
> +      src = seabios.src;

`nixd` tells me there's an error with that `cp` line if I remove the Qubes `src`, while no error occurs if I remove the `seabios.src` `src`. This leads me to believe the latter is unused.

Either that, or we've discovered a bug in `nixd`!
