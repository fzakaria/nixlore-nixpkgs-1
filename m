From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: export `class` inside `specialArgs`
Date: Thu, 03 Apr 2025 06:18:51 +0000
Message-ID: <395141.rc2026282755@nixpkgs.nixlore.dev>
In-Reply-To: <395141.rc2025095777@nixpkgs.nixlore.dev>
References: <395141@nixpkgs.nixlore.dev> <395141.rc2025095777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395141#discussion_r2026282755
X-GitHub-Login: Enzime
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

Is this change what you meant?
