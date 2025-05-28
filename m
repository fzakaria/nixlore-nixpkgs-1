From: "KireinaHoro" <KireinaHoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcWithPackages: more robust searching for dylib to link on macOS
Date: Wed, 28 May 2025 14:50:58 +0000
Message-ID: <411741.rc2112113727@nixpkgs.nixlore.dev>
In-Reply-To: <411741.rc2112029877@nixpkgs.nixlore.dev>
References: <411741@nixpkgs.nixlore.dev> <411741.rc2112029877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411741#discussion_r2112113727
X-GitHub-Login: KireinaHoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -156,11 +156,11 @@ else
>  
>            # Boot libraries are located differently than other libraries since GHC 9.6, so handle them separately.
>            if [[ -x "${bootLibDir}" ]]; then
> -            ln -s "${bootLibDir}"/*.dylib $dynamicLinksDir
> +            find "${bootLibDir}" -name '*.dylib' -exec ln -s {} "$dynamicLinksDir" \;

And also `ln -t` does not exist on macOS:

```
NAME
     ln, link – link files

SYNOPSIS
     ln [-L | -P | -s [-F]] [-f | -iw] [-hnv] source_file
        [target_file]
     ln [-L | -P | -s [-F]] [-f | -iw] [-hnv] source_file ...
        target_dir
     link source_file target_file
```

(might not be an issue?  Not sure if `stdenv` for Darwin has GNU coreutils or not...)
