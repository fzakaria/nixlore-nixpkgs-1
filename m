From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Sun, 11 Aug 2024 15:19:33 +0000
Message-ID: <324127.rc1713007062@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1712991167@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1712991167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1713007062
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -0,0 +1,318 @@
> [...]
> +      inherit (meta)
> +        description
> +        homepage
> +        license
> +        maintainers
> +        platforms
> +        ;
> +      mainProgram = "machine-learning";

~I don't see what's shared between cli and server.~ EDIT: I see, `preBuild` is. But that can be passed to the `cli.nix` expression.
I suggest we have a `machine-learning.nix` and `cli.nix` because those two expressions are pretty long by themselves.
