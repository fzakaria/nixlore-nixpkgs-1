From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 17:47:42 +0000
Message-ID: <286522.rc1478645338@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1478513642@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1478513642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1478645338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma6.nix b/nixos/modules/services/x11/desktop-managers/plasma6.nix
> @@ -0,0 +1,264 @@
> [...]
> +      package = kdePackages.sddm.overrideAttrs (old: {
> +        buildInputs = old.buildInputs ++ (with kdePackages; [kirigami qtsvg ksvg plasma5support qt5compat breeze-icons]);
> +      });
> +      theme = mkDefault "breeze";
> +    };
> +
> +    security.pam.services = {
> +      # FIXME: needs to use Qt6 kwallet somehow

Since https://github.com/NixOS/nixpkgs/pull/255547 it is no longer a gigantic mess and somewhat managable
