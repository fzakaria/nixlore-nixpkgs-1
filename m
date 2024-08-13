From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] importNpmLock.buildNodeModules: init
Date: Tue, 13 Aug 2024 23:13:47 +0000
Message-ID: <333137.rc1716078495@nixpkgs.nixlore.dev>
In-Reply-To: <333137.patch.9c7ff7277cdc@nixpkgs.nixlore.dev>
References: <333137@nixpkgs.nixlore.dev> <333137.patch.9c7ff7277cdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333137#discussion_r1716078495
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
> @@ -127,8 +127,54 @@ in
> [...]
> +      '';
> +    });
> +
>    inherit hooks;
> -  inherit (hooks) npmConfigHook;
> +  inherit (hooks) npmConfigHook linkNodeModulesHook;
>  
>    __functor = self: self.importNpmLock;

Note that the newly introduced `self` is shadowed here.
