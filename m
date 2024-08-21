From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hook.sh: split out `cmakeDefaultFlags`
Date: Wed, 21 Aug 2024 20:17:05 +0000
Message-ID: <335682.rc1725705019@nixpkgs.nixlore.dev>
In-Reply-To: <335682.patch.fefeb960682a@nixpkgs.nixlore.dev>
References: <335682@nixpkgs.nixlore.dev> <335682.patch.fefeb960682a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335682#discussion_r1725705019
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
> @@ -90,40 +57,77 @@ cmakeConfigurePhase() {
> [...]
>      if [ "${buildPhase-}" = ninjaBuildPhase ]; then
> -        prependToVar cmakeFlags "-GNinja"
> +        cmakeDefaultFlags+=("-GNinja")
>      fi
>  
> -    local flagsArray=()
> +    local flagsArray=("${cmakeDefaultFlags[@]}")
>      concatTo flagsArray cmakeFlags cmakeFlagsArray

You could just add `cmakeDefaultFlags` to the `concatTo` below. Imho makes it easier to read.
