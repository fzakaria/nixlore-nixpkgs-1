From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcWithPackages: more robust searching for dylib to link on macOS
Date: Wed, 28 May 2025 15:15:50 +0000
Message-ID: <411741.rc2112168552@nixpkgs.nixlore.dev>
In-Reply-To: <411741.rc2112029877@nixpkgs.nixlore.dev>
References: <411741@nixpkgs.nixlore.dev> <411741.rc2112029877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411741#discussion_r2112168552
X-GitHub-Login: wolfgangwalther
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

> (might not be an issue? Not sure if `stdenv` for Darwin has GNU coreutils or not...)

That's not a problem, no. Just tested a random package using that syntax on darwin, works.
