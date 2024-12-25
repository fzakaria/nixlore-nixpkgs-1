From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma6: default to Wayland for SDDM
Date: Wed, 25 Dec 2024 07:25:15 +0000
Message-ID: <368074.rc1897165232@nixpkgs.nixlore.dev>
In-Reply-To: <368074.patch.7a2cb2ad1573@nixpkgs.nixlore.dev>
References: <368074@nixpkgs.nixlore.dev> <368074.patch.7a2cb2ad1573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368074#discussion_r1897165232
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
> @@ -302,7 +302,10 @@ in
>      services.displayManager.sddm = {
>        package = kdePackages.sddm;
>        theme = mkDefault "breeze";
> -      wayland.compositor = "kwin";
> +      wayland = {
> +        enable = true;
> +        compositor = "kwin";

Should these maybe be behind a `mkDefault`?
