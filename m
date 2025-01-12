From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/syncthing: define and handle encryptionPassword option
Date: Sun, 12 Jan 2025 21:25:33 +0000
Message-ID: <342138.rc1912539961@nixpkgs.nixlore.dev>
In-Reply-To: <342138.patch.0bc8c16f7da3@nixpkgs.nixlore.dev>
References: <342138@nixpkgs.nixlore.dev> <342138.patch.0bc8c16f7da3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342138#discussion_r1912539961
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -378,11 +445,30 @@ in {
> [...]
> -                    type = types.listOf types.str;
> +                    type = types.oneOf [
> +                      (types.listOf types.str)
> +                      (types.attrsOf (types.submodule ({ name, ... }: {
> +                        freeformType = settingsFormat.type;
> +                        options = {
> +                          encryptionPassword = mkOption {
> +                            type = types.nullOr types.str;

nit: 
```suggestion
                            type = types.nullOr types.path;
```

We should also add an assertion like [this one in step-ca](https://github.com/NixOS/nixpkgs/blob/320649722ab1d50ab19540b1c9113fc7f789e6f0/nixos/modules/services/security/step-ca.nix#L91-L96) to make sure people don't accidentally leak the password into their store.

(I was sure we had a type that would enforce this, but AFAICT, we don't. I've sent out a PR implementing a `types.pathNotInStore` here: https://github.com/NixOS/nixpkgs/pull/373287)
