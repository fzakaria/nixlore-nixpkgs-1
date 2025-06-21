From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.filesystem.resolveDefaultNix: init
Date: Sat, 21 Jun 2025 20:11:12 +0000
Message-ID: <418824.rc2160138756@nixpkgs.nixlore.dev>
In-Reply-To: <418824.rc2160133405@nixpkgs.nixlore.dev>
References: <418824@nixpkgs.nixlore.dev> <418824.rc2160133405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418824#discussion_r2160138756
X-GitHub-Login: roberth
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

For `pathIsDirectory` it has to be absolute. A relative path string is not enough info for path resolution, and this function does not have a way to know the base directory it should be relative to.
A version of this that knows about a base directory could be written, but that seems over-engineered as it can usually be resolved to absolute path string or to a path value by the caller beforehand.
It's usually better to avoid any string paths when referring to "evaluation files" anyway.
