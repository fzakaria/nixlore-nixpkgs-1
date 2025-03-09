From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 1.1.0
Date: Sun, 09 Mar 2025 14:54:28 +0000
Message-ID: <385145.rc1986343479@nixpkgs.nixlore.dev>
In-Reply-To: <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
References: <385145@nixpkgs.nixlore.dev> <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385145#discussion_r1986343479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/opencloud.nix b/nixos/modules/services/web-apps/opencloud.nix
> @@ -0,0 +1,212 @@
> [...]
> +
> +      environment = lib.mkOption {
> +        type = types.attrsOf types.str;
> +        default = { };
> +        description = ''
> +          Extra config options.
> +
> +          Note that all the attributes here will be copied to /nix/store/ and will be world readable. Options like *_PASSWORD or *_SECRET should be part of     [environmentFile](#opt-services.opencloud.environmentFile) instead, and are only provided here for illustrative purpose.

This attributes are not copied, that is technically wrong. They are written to a file which is placed in the nix store.

Don't provide examples for illustration purposes if they are bad advice.
