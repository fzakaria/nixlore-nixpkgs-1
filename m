From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/espanso: provide required capabilities for espanso-wayland
Date: Tue, 04 Nov 2025 22:38:37 +0000
Message-ID: <423931.rc2492229586@nixpkgs.nixlore.dev>
In-Reply-To: <423931.patch.6267196d63a1@nixpkgs.nixlore.dev>
References: <423931@nixpkgs.nixlore.dev> <423931.patch.6267196d63a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423931#discussion_r2492229586
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
> @@ -25,10 +25,33 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> +    security.wrappers.espanso = lib.mkIf (cfg.package == pkgs.espanso-wayland) {

Instead of comparing for this exact package, I'd update the espanso package definition to expose whether the package was built with wayland support as, e.g., `passthru = { inherit waylandSupport; };`, and then this can become `lib.mkIf (cfg.package.waylandSupport or false)`.
