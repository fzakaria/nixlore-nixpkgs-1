From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/espanso: provide required capabilities for espanso-wayland
Date: Mon, 28 Sep 2026 12:58:44 +0000
Message-ID: <423931.rc4122406251@nixpkgs.nixlore.dev>
In-Reply-To: <423931.patch.6267196d63a1@nixpkgs.nixlore.dev>
References: <423931@nixpkgs.nixlore.dev> <423931.patch.6267196d63a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423931#discussion_r4122406251
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
> @@ -25,10 +25,23 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> +    security.wrappers.espanso = lib.mkIf (cfg.package.waylandSupport or false) {
> +      capabilities = "cap_dac_override+p";

cap_dac_override is usually trivially turned into root
