From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librespeed-{go,rust},nixos/librespeed: init
Date: Sun, 05 Oct 2025 15:36:58 +0000
Message-ID: <345505.rc2404538589@nixpkgs.nixlore.dev>
In-Reply-To: <345505.patch.6af67500fe5d@nixpkgs.nixlore.dev>
References: <345505@nixpkgs.nixlore.dev> <345505.patch.6af67500fe5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345505#discussion_r2404538589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librespeed.nix b/nixos/modules/services/web-apps/librespeed.nix
> @@ -0,0 +1,408 @@
> [...]
> +          default =
> +            if (cfg.domain != null) then "webmaster@${cfg.domain}" else "webmaster@${config.networking.fqdn}";
> +          defaultText = lib.literalExpression ''
> +            if (config.services.librespeed.domain != null) then
> +              "webmaster@''${config.services.librespeed.domain}"
> +            else
> +              "webmaster@''${config.networking.fqdn}";
> +          '';

There is no guarantee that mail on this domain can be received nor even if it is being read which makes this a bad default.
