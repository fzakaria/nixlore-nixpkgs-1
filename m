From: "iwanb" <iwanb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unfs3: fix build on gcc-14
Date: Tue, 11 Mar 2025 21:24:56 +0000
Message-ID: <389081.rc1990147882@nixpkgs.nixlore.dev>
In-Reply-To: <389081.rc1990103887@nixpkgs.nixlore.dev>
References: <389081@nixpkgs.nixlore.dev> <389081.rc1990103887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389081#discussion_r1990147882
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unfs3/package.nix b/pkgs/by-name/un/unfs3/package.nix
> @@ -20,6 +23,14 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  patches = [
> +    # Fix implicit declaration warning with GCC 14
> +    (fetchpatch {
> +      url = "https://gitlab.alpinelinux.org/alpine/aports/-/raw/152dc14a65a89f253294cc5b4c96cf0d6658711a/main/unfs3/implicit.patch";
> +      hash = "sha256-YjTVOBpxda5MAYwmtg+I34HgmJDXaTi6xr/XWrOMINg=";
> +    })

Changed to `fetchpatch2` (doesn't seem documented/recommended in the manual though? https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches ). `?full_index=1` does not apply here, the patch does not come from GitHub.
