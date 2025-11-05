From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/espanso: provide required capabilities for espanso-wayland
Date: Wed, 05 Nov 2025 20:35:32 +0000
Message-ID: <423931.rc2496062329@nixpkgs.nixlore.dev>
In-Reply-To: <423931.rc2492237542@nixpkgs.nixlore.dev>
References: <423931@nixpkgs.nixlore.dev> <423931.rc2492237542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423931#discussion_r2496062329
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
> @@ -25,10 +25,33 @@ in
> [...]
> +      owner = "root";
> +      group = "root";
> +      source = lib.getExe (
> +        pkgs.espanso-wayland.overrideAttrs (old: {
> +          patchPhase =
> +            old.patchPhase or ""
> +            + ''
> +              substituteInPlace espanso/src/cli/daemon/mod.rs \

@niklaskorz Maybe a little more discussion on this one -- I specifically did *not* include this in the package because the package itself is also run on non-NixOS linuxes and should *not* have this applied in that case. In my mind, this workaround should only be applied through the NixOS module (as that is the only case in which the security wrapper script will exist).

Does that make sense? Do you think there's another path?
