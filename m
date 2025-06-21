From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.filesystem.resolveDefaultNix: init
Date: Sat, 21 Jun 2025 20:15:44 +0000
Message-ID: <418824.rc2160139617@nixpkgs.nixlore.dev>
In-Reply-To: <418824.rc2160133405@nixpkgs.nixlore.dev>
References: <418824@nixpkgs.nixlore.dev> <418824.rc2160133405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418824#discussion_r2160139617
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -454,4 +454,46 @@ in
> [...]
> +
> +    ```
> +    resolveDefaultNix :: (Path | String) -> (Path | String)
> +    ```
> +
> +    # Inputs
> +
> +    A single argument which can be a [path](https://nix.dev/manual/nix/stable/language/types#type-path) value or a string containing an absolute path.

Ah, I only looked at the `isString` branch. `pathIsDirectory` will fail, ok.

If we *wanted* to support relative paths *for the string case*, then we'd just need to swap the conditions, I guess? Aka make `isString` come first.

I agree that it's cleaner this way around, though.
