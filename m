From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Sat, 03 Feb 2024 10:39:15 +0000
Message-ID: <278454.rc1477043633@nixpkgs.nixlore.dev>
In-Reply-To: <278454.rc1476032376@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.rc1476032376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1477043633
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -0,0 +1,89 @@
> [...]
> +      default = 9000;
> +      description = "Port on which to serve the Mealie service.";
> +    };
> +
> +    settings = lib.mkOption {
> +      type = lib.types.submodule {
> +        freeformType = with lib.types; attrsOf str;
> +      };

Changed back to `attrsOf anything` so we can use numbers and booleans
