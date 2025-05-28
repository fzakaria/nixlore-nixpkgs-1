From: "KireinaHoro" <KireinaHoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcWithPackages: more robust searching for dylib to link on macOS
Date: Wed, 28 May 2025 15:18:55 +0000
Message-ID: <411741.rc2112174626@nixpkgs.nixlore.dev>
In-Reply-To: <411741.rc2112029877@nixpkgs.nixlore.dev>
References: <411741@nixpkgs.nixlore.dev> <411741.rc2112029877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411741#discussion_r2112174626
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

IMO we shouldn't fail -- the thing happening here is that we create symlinks for dylibs from the Haskell packages to inject into GHC.  Some packages don't ship a dylib -- that should be ok and allowed.  In fact, the error before was assuming that all packages will ship a dylib, which is not true for some packages (e.g. `ghc-paths` I think).
