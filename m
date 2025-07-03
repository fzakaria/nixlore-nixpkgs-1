From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: improve scalability - reduce superfluous unit activations
Date: Thu, 03 Jul 2025 12:49:54 +0000
Message-ID: <422076.rc2182703867@nixpkgs.nixlore.dev>
In-Reply-To: <422076.patch.98ecc9035d67@nixpkgs.nixlore.dev>
References: <422076@nixpkgs.nixlore.dev> <422076.patch.98ecc9035d67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422076#discussion_r2182703867
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
> @@ -1177,15 +1180,26 @@ in
>                roundRobinApplyAttrs selfsignServiceFunctions concurrencyLockfiles
>              else
>                lib.mapAttrs (_: f: f null) selfsignServiceFunctions;
> +          # This indirection is needed because the actual renewal units remain
> +          # active so that s-t-c can update them based on changes.
> +          triggerRenewServices = lib.mapAttrs' (

It might make sense to split up  into two services.  One for `lego run` (request new certificate) and one for `lego renew`.

`lego renew` only runs through timer. `lego run` can instead by pulled in by `multi-user.target` (or whatever service pulls it in).

Then I think the stuff here gets a bit clearer
