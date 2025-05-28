From: "KireinaHoro" <KireinaHoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcWithPackages: more robust searching for dylib to link on macOS
Date: Wed, 28 May 2025 14:50:05 +0000
Message-ID: <411741.rc2112111680@nixpkgs.nixlore.dev>
In-Reply-To: <411741.rc2112029877@nixpkgs.nixlore.dev>
References: <411741@nixpkgs.nixlore.dev> <411741.rc2112029877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411741#discussion_r2112111680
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

But in this case the command will fail, no?  It's ok for a directory to not contain any `dylib` file -- find will not fail but `ln -st` will.
