From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dyalog: 19.0.48958 -> 19.0.49960, also apply patchelf to dyalog.rt
Date: Sat, 20 Jul 2024 03:32:04 +0000
Message-ID: <316495.rc1685233112@nixpkgs.nixlore.dev>
In-Reply-To: <316495.patch.d22d611a08a3@nixpkgs.nixlore.dev>
References: <316495@nixpkgs.nixlore.dev> <316495.patch.d22d611a08a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316495#discussion_r1685233112
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dy/dyalog/package.nix b/pkgs/by-name/dy/dyalog/package.nix
> @@ -143,8 +143,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    # Register some undeclared runtime dependencies to be patched in by autoPatchelfHook
> +  # Note: dyalog.rt is used internally to run child APL processes in
>    preFixup = ''
> -    patchelf ${dyalogHome}/dyalog --add-needed libncurses.so
> +    for exec in "dyalog" "dyalog.rt"; do
> +        patchelf ${dyalogHome}/$exec --add-needed libncurses.so
> +    done

```suggestion
    patchelf ${dyalogHome}/{dyalog,dyalog.rt} --add-needed libncurses.so
```
Removing the `for` loop makes the diff a bit more minimal.
