From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notonoto: fix font installation issues, notonoto-hs: init at 0.0.3
Date: Sat, 01 Feb 2025 11:24:09 +0000
Message-ID: <359496.rc1938256960@nixpkgs.nixlore.dev>
In-Reply-To: <359496.patch.eab9d148d22e@nixpkgs.nixlore.dev>
References: <359496@nixpkgs.nixlore.dev> <359496.patch.eab9d148d22e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359496#discussion_r1938256960
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notonoto/package.nix b/pkgs/by-name/no/notonoto/package.nix
> @@ -14,10 +17,29 @@ stdenvNoCC.mkDerivation rec {
>      hash = "sha256-1dbx4yC8gL41OEAE/LNDyoDb4xhAwV5h8oRmdlPULUo=";
>    };
>  
> +  nativeBuildInputs = [
> +    fontforge
> +    python3Packages.setuptools

Don't need setuptools here this was a missing dependency in ttfautohint-py fixed in #378514.
Added the version of python where we added the decencies before instead. 
```suggestion
    python3'
```
