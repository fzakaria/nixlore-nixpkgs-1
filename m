From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild: init build-image subcommand
Date: Fri, 22 Nov 2024 12:06:52 +0000
Message-ID: <347275.rc1853816244@nixpkgs.nixlore.dev>
In-Reply-To: <347275.rc1853570859@nixpkgs.nixlore.dev>
References: <347275@nixpkgs.nixlore.dev> <347275.rc1853570859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347275#discussion_r1853816244
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -838,9 +838,7 @@ mapAliases {
>    nixUnstable = throw "nixUnstable has been removed. For bleeding edge (Nix master, roughly weekly updated) use nixVersions.git, otherwise use nixVersions.latest."; # Converted to throw 2024-04-22
>    nix_2_3 = nixVersions.nix_2_3;
>    nixfmt = lib.warn "nixfmt was renamed to nixfmt-classic. The nixfmt attribute may be used for the new RFC 166-style formatter in the future, which is currently available as nixfmt-rfc-style" nixfmt-classic; # Added 2024-03-31
> -
> -  # When the nixops_unstable alias is removed, nixops_unstable_minimal can be renamed to nixops_unstable.
> -
> +  nixos-generators = throw "nixos-generators has been upstreamed. Use 'nixos-rebuild build-image' instead."; # Added 2024-11-18

True! I put that in when I had a port of the nixos-generate cli from nixos-generators added, but decided it's not really worth the effort. So lets keep upstream nixos-generators for the time being :)

On a related note, I just did push the missing variants
