From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: add environmentFile option
Date: Sun, 10 Nov 2024 15:22:55 +0000
Message-ID: <350944.rc1835720770@nixpkgs.nixlore.dev>
In-Reply-To: <350944.rc1821561354@nixpkgs.nixlore.dev>
References: <350944@nixpkgs.nixlore.dev> <350944.rc1821561354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350944#discussion_r1835720770
X-GitHub-Login: bct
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

I just changed this to `types.path`, I don't think the validation was actually accomplishing what it was supposed to anyways. (I copied it from `services/web-apps/immich.nix`)
