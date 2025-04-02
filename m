From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: export `class` inside `specialArgs`
Date: Wed, 02 Apr 2025 15:33:25 +0000
Message-ID: <395141.rc2025095777@nixpkgs.nixlore.dev>
In-Reply-To: <395141.patch.6de9039315c8@nixpkgs.nixlore.dev>
References: <395141@nixpkgs.nixlore.dev> <395141.patch.6de9039315c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395141#discussion_r2025095777
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -232,19 +235,19 @@ let
> [...]
>        merged =
>          let collected = collectModules
>            class
> -          (specialArgs.modulesPath or "")
> +          (extendedSpecialArgs.modulesPath or "")
>            (regularModules ++ [ internalModule ])
> -          ({ inherit lib options config specialArgs; } // specialArgs);
> +          ({ inherit lib options config; specialArgs = extendedSpecialArgs; } // extendedSpecialArgs );

This is a very literal interpretation of _add to specialArgs_. That's kinda ok, but not required.
What you can see (mostly) here is that _module arguments_ = _built-in arguments_ + _special args_ +  _\_module.args_.

So instead of making `_class` a special arg, we could make it a built-in arg, saving us the `extendedSpecialArgs` binding, a `//`, and most of all, it will be a bit simpler and IMO more consistent.
