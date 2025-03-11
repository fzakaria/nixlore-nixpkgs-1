From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: disallow setting config, options in specialArgs of evalModules
Date: Tue, 11 Mar 2025 09:19:03 +0000
Message-ID: <388834.rc1988772434@nixpkgs.nixlore.dev>
In-Reply-To: <388834.patch.b74ffe1cb309@nixpkgs.nixlore.dev>
References: <388834@nixpkgs.nixlore.dev> <388834.patch.b74ffe1cb309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388834#discussion_r1988772434
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -101,6 +102,7 @@ let
>                  , # This would be remove in the future, Prefer _module.check option instead.
>                    check ? true
>                  }:
> +    assert assertMsg (!specialArgs?config) "Do not set config in the specialArgs argument to evalModules.";

See the lines below:

https://github.com/NixOS/nixpkgs/blob/effb331e15ee05389c1e3f77bcbfc2f7aed7daf2/lib/modules.nix#L154-L196

I doubt if passing all of these predefined arguments are unwelcome and can lead to undefined behavior. Even `pkgs` has a more standard way to override.

Besides that, I don't think I have enough knowledge to review changes here.
