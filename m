From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Sun, 11 Aug 2024 13:41:58 +0000
Message-ID: <324127.rc1712989939@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.cedcd9f4f02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1712989939
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -0,0 +1,297 @@
> [...]
> +    };
> +    secretsFile = mkOption {
> +      type = types.nullOr (
> +        types.str
> +        // {
> +          # We don't want users to be able to pass a path literal here but
> +          # it should look like a path.
> +          check = it: lib.isString it && lib.types.path.check it;

I don't think these homegrown solutions are a good idea until something like https://github.com/NixOS/nixpkgs/pull/78640 is resolved.
