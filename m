From: "thomie" <thomie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell-generic-builder: fix bug when buildTarget does not depend on library
Date: Mon, 31 Mar 2025 07:47:12 +0000
Message-ID: <392228.rc2020547954@nixpkgs.nixlore.dev>
In-Reply-To: <392228.rc2008972593@nixpkgs.nixlore.dev>
References: <392228@nixpkgs.nixlore.dev> <392228.rc2008972593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392228#discussion_r2020547954
X-GitHub-Login: thomie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -653,7 +664,9 @@ stdenv.mkDerivation ({
>        mkdir -p "$packageConfDir"
>        ${setupCommand} register --gen-pkg-config=$packageConfFile
>        if [ -d "$packageConfFile" ]; then
> -        mv "$packageConfFile/"* "$packageConfDir"
> +        for file in "$packageConfFile/"*; do
> +          mv "$file" "$packageConfDir"
> +        done


> mv "$packageConfFile/"* "$packageConfDir" || true

Hm, that would silence other errors that might occur during the `mv`.

How about instead of this for loop, we test whether the directory is non-empty:

```sh
if [ -d "$packageConfFile" ] && [ "$(ls -A "$packageConfFile")" ];
```


> Although, I am missing **why** the directory can be empty? Is this a separate bug fix?

The directory can now be empty when `buildTarget` doesn't include any libraries (or targets that depend on libraries), but the package does contain at least one library (so `isLibrary=true`). It's not a separate bug fix. Before, the `register` step would already have failed in this scenario. 

One could argue there is another bug in this file, and that is the existence or usage of the `isLibrary` variable. It's not quite clear what `isLibrary` means or is supposed to do when a `buildTarget` is set. Perhaps we should try to remove the `isLibrary` variable, and make sure all code works whether we're configuring/building/installing a library or not. For example, after this change set, I think we can already remove the `if` clause from the start of the `installPhase`, but I didn't try it:

```
    ${if !isLibrary && buildTarget == "" then "${setupCommand} install"
      # ^^ if the project is not a library, and no build target is specified, we can just use "install".
      else if !isLibrary then "${setupCommand} copy ${buildTarget}"
      # ^^ if the project is not a library, and we have a build target, then use "copy" to install
      # just the target specified; "install" will error here, since not all targets have been built.
```
