From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: disallow setting config, options in specialArgs of evalModules
Date: Sat, 15 Mar 2025 00:37:49 +0000
Message-ID: <388834.rc1996463059@nixpkgs.nixlore.dev>
In-Reply-To: <388834.rc1988772434@nixpkgs.nixlore.dev>
References: <388834@nixpkgs.nixlore.dev> <388834.rc1988772434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388834#discussion_r1996463059
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -101,6 +102,7 @@ let
>                  , # This would be remove in the future, Prefer _module.check option instead.
>                    check ? true
>                  }:
> +    assert assertMsg (!specialArgs?config) "Do not set config in the specialArgs argument to evalModules.";

Individual Module System applications and submodules can and should add their own checks if they have problems with this kind of thing.

Maybe collisions between `_module.args` and `specialArgs` could be warned about generically and later forbidden. It seems feasible to check this as `_module.args` `apply`, or perhaps, somewhat more expensively, by changing `applyModuleArgs` to `seq` a new argument that performs the check provided by a `let` in a caller. That would be messy, but a plan B nonetheless.
