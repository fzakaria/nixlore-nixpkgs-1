From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Rebuildable system & appliance
Date: Thu, 26 Oct 2023 09:28:28 +0000
Message-ID: <263462.rc1372866140@nixpkgs.nixlore.dev>
In-Reply-To: <263462.patch.b3c1d8c9aea8@nixpkgs.nixlore.dev>
References: <263462@nixpkgs.nixlore.dev> <263462.patch.b3c1d8c9aea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263462#discussion_r1372866140
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activatable-system.nix b/nixos/modules/system/activation/activatable-system.nix
> @@ -60,6 +62,17 @@ in
> [...]
> +      type = lib.types.bool;
> +      default = true;
> +      description = lib.mdDoc ''
> +        Exclude switch-to-confguration.pl from toplevel, rendering the system
> +        unable to be re-built via `nixos-rebuild.
> +
> +        This is interesting for image based appliances where you don't want to
> +        dynamically re-build the system.

```suggestion
        This is good for image based appliances where updates are handled outside the image. Reducing features makes the image lighter and slightly more secure.
```
