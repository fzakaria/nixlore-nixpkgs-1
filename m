From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/espanso: provide required capabilities for espanso-wayland
Date: Tue, 04 Nov 2025 22:40:00 +0000
Message-ID: <423931.rc2492231684@nixpkgs.nixlore.dev>
In-Reply-To: <423931.rc2492229586@nixpkgs.nixlore.dev>
References: <423931@nixpkgs.nixlore.dev> <423931.rc2492229586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423931#discussion_r2492231684
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
> @@ -25,10 +25,33 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> +    security.wrappers.espanso = lib.mkIf (cfg.package == pkgs.espanso-wayland) {

Awesome, I was wondering how to best accomplish this. Will do.
