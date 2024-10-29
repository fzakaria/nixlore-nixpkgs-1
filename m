From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: add environmentFile option
Date: Tue, 29 Oct 2024 21:36:20 +0000
Message-ID: <350944.rc1821561354@nixpkgs.nixlore.dev>
In-Reply-To: <350944.patch.d581c42d5d55@nixpkgs.nixlore.dev>
References: <350944@nixpkgs.nixlore.dev> <350944.patch.d581c42d5d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350944#discussion_r1821561354
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -228,6 +234,27 @@ in
> [...]
> +      type = types.nullOr (
> +        types.str
> +        // {
> +          # We don't want users to be able to pass a path literal here but
> +          # it should look like a path.
> +          check = it: lib.isString it && lib.types.path.check it;
> +        }
> +      );

I don't like that we are doing a custom type here when this should really be in lib/types.nix next to the pathInStore, namely pathNotInStore.
