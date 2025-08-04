From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: improve scalability - reduce superfluous unit activations
Date: Mon, 04 Aug 2025 12:06:15 +0000
Message-ID: <422076.rc2251279385@nixpkgs.nixlore.dev>
In-Reply-To: <422076.patch.98ecc9035d67@nixpkgs.nixlore.dev>
References: <422076@nixpkgs.nixlore.dev> <422076.patch.98ecc9035d67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422076#discussion_r2251279385
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -365,67 +341,113 @@ let
> [...]
> +
> +        wantedBy = [ "multi-user.target" ];
> +
>          after = [ "acme-setup.service" ];
> -        requires = [ "acme-setup.service" ];
> +
> +        # Whenever this service starts (on boot, through dependencies, through
> +        # changes we trigger the acme-order-renew service to give it a chance

nit:
```suggestion
        # changes) we trigger the acme-order-renew service to give it a chance
```
