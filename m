From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add flake information to lib.trivial
Date: Mon, 15 Jan 2024 20:02:07 +0000
Message-ID: <278522.rc1452710504@nixpkgs.nixlore.dev>
In-Reply-To: <278522.patch.ab358509ce4d@nixpkgs.nixlore.dev>
References: <278522@nixpkgs.nixlore.dev> <278522.patch.ab358509ce4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278522#discussion_r1452710504
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -232,6 +232,31 @@ in {
> [...]
> +     See: https://github.com/NixOS/nix/issues/5868
> +          https://github.com/NixOS/nix/issues/9428
> +  */
> +  nixpkgsStorePathString = if lib.trivial.inPureEvalMode || !(lib.strings.isStorePath (toString ../.))
> +    # If we are in pure eval mode and we are not a flake, we cannot generate
> +    # the string with context. Not much we can do.
> +    then "${../.}"
> +    else builtins.storePath ../.;

I had a hard time making sense of the logic here, I think this is better:
```suggestion
  nixpkgsStorePathString =
    if lib.strings.isStorePath (toString ../.) then
      # While `toString ../.` is already a store path here, it doesn't contain a dependency on that store path.
      # We can use `builtins.storePath` to establishes a dependency on an existing store path
      if lib.trivial.inPureEvalMode then
        # However, in pure eval mode, that builtin is not currently supported, see https://github.com/NixOS/nix/issues/5868.
        # So we fall back to string interpolation of a path, which copies the path that's already in the store to the store once more,
        # which is slow and gives it a doubly-hashed base name, but there's not much we can do
        # See also https://github.com/NixOS/nix/issues/9428
        "${../.}"
      else
        # Only outside pure eval we can actually use builtins.storePath, which can re-use the existing store path
        builtins.storePath ../.
    else
      # Here ../. is not in the store already, so we need to use string interpolation to copy the path to the store.
      "${../.}"
```
