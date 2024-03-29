From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages.RQuantLib: Fix quantlib
Date: Fri, 29 Mar 2024 22:23:58 +0000
Message-ID: <300087.rc1544918679@nixpkgs.nixlore.dev>
In-Reply-To: <300087.rc1544908277@nixpkgs.nixlore.dev>
References: <300087@nixpkgs.nixlore.dev> <300087.rc1544908277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300087#discussion_r1544918679
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quantlib/default.nix b/pkgs/development/libraries/quantlib/default.nix
> @@ -7,20 +7,32 @@
> [...]
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [ boost ];
>  
> +  # Required by RQuantLib, may be beneficial for others too
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt --replace-fail \
> +    "QL_HIGH_RESOLUTION_DATE \"Enable date resolution down to microseconds\" OFF" \
> +    "QL_HIGH_RESOLUTION_DATE \"Enable date resolution down to microseconds\" ON"

We could leave it off in quantlib, and override it in RQuantLib, but that's too much fuss for something that's probably useful for the main lib as well, no?
