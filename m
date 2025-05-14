From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treefmt: refactor `withConfig` and `buildConfig` to use `evalConfig`
Date: Wed, 14 May 2025 00:12:21 +0000
Message-ID: <406685.rc2087807086@nixpkgs.nixlore.dev>
In-Reply-To: <406685.rc2087774775@nixpkgs.nixlore.dev>
References: <406685@nixpkgs.nixlore.dev> <406685.rc2087774775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406685#discussion_r2087807086
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/treefmt/modules/default.nix b/pkgs/by-name/tr/treefmt/modules/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +        Settings used to build a treefmt config file.
> +      '';
> +    };
> +
> +    configFile = lib.mkOption {
> +      type = lib.types.path;
> +      # Ensure file is copied to the store
> +      apply = file: if lib.isDerivation file then file else "${file}";

I may have missed something, but having a `"${}"` in the option's apply function feels like good practice.

This means if the option is a) defined by users to a non-store-path and b) read directly (without using the `result` option), it will be coerced into a store-path.

This only really affects users who are using `treefmt.evalConfig` manually, instead of `treefmt.withConfig` or `treefmt.buildConfig`.
