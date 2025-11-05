From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/espanso: provide required capabilities for espanso-wayland
Date: Wed, 05 Nov 2025 21:02:12 +0000
Message-ID: <423931.rc2496151066@nixpkgs.nixlore.dev>
In-Reply-To: <423931.rc2492237542@nixpkgs.nixlore.dev>
References: <423931@nixpkgs.nixlore.dev> <423931.rc2492237542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423931#discussion_r2496151066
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

Although I suppose the `securityWrapperPath` should be assumed to be `null` in those cases, so it shouldn't affect them...
