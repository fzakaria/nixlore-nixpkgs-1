From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 17:07:16 +0000
Message-ID: <286522.rc1478592950@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1478513642@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1478513642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1478592950
X-GitHub-Login: mjm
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

Can I ask what specifically is the issue or what is blocking this right now?
