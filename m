From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alist: init
Date: Thu, 14 Nov 2024 15:58:40 +0000
Message-ID: <355716.rc1842474878@nixpkgs.nixlore.dev>
In-Reply-To: <355716.patch.662685a42111@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev> <355716.patch.662685a42111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716#discussion_r1842474878
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,294 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    # Let Alist read tls-related configurations from environment variables
> +    services.alist.settings.force = false;
> +
> +    # Alist may store files in local paths, so make the alist user permanent.
> +    users.users.alist = lib.optionalAttrs (cfg.user == null) {

Use mkIf
