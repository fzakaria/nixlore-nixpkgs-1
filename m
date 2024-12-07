From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix cross eval issues
Date: Sat, 07 Dec 2024 16:45:42 +0000
Message-ID: <362546.rc1874531438@nixpkgs.nixlore.dev>
In-Reply-To: <362546.patch.266e22539baa@nixpkgs.nixlore.dev>
References: <362546@nixpkgs.nixlore.dev> <362546.patch.266e22539baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362546#discussion_r1874531438
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -802,7 +802,7 @@ stdenv.mkDerivation ({
>          buildInputs =
>            otherBuildInputsSystem;
>          LANG = "en_US.UTF-8";
> -        LOCALE_ARCHIVE = lib.optionalString (stdenv.hostPlatform.libc == "glibc") "${buildPackages.glibcLocales}/lib/locale/locale-archive";
> +        LOCALE_ARCHIVE = lib.optionalString (stdenv.hostPlatform.libc == "glibc" && buildPackages.glibcLocales != null) "${buildPackages.glibcLocales}/lib/locale/locale-archive";

```suggestion
        LOCALE_ARCHIVE = lib.optionalString (stdenv.buildPlatform.libc == "glibc") "${buildPackages.glibcLocales}/lib/locale/locale-archive";
```

This would make the condition the same we use in the actual builder, probably old code that never got fixed. `LOCALE_ARCHIVE` only influences the runtime so it makes no sense to set it based on host in the build environment.

https://github.com/NixOS/nixpkgs/blob/e1bdae5eb8c5efd0da2ba8882c257b4a73137a58/pkgs/development/haskell-modules/generic-builder.nix#L855
