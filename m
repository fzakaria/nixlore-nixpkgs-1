From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bluespec: Fix wrong executable name for bsc
Date: Fri, 04 Apr 2025 16:09:07 +0000
Message-ID: <396049.rc2029092571@nixpkgs.nixlore.dev>
In-Reply-To: <396049.rc2029048332@nixpkgs.nixlore.dev>
References: <396049@nixpkgs.nixlore.dev> <396049.rc2029048332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396049#discussion_r2029092571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluespec/package.nix b/pkgs/by-name/bl/bluespec/package.nix
> @@ -212,12 +214,16 @@ stdenv.mkDerivation rec {
> [...]
>    postFixup = ''
>      # https://github.com/B-Lang-org/bsc/blob/65e3a87a17f6b9cf38cbb7b6ad7a4473f025c098/src/comp/bsc.hs#L1839
> -    wrapProgram $out/bin/bsc --prefix PATH : ${
> -      lib.makeBinPath (if stdenv.hostPlatform.isDarwin then [ cctools ] else [ targetPackages.stdenv.cc ])
> -    }
> +    # `/bin/bsc` is a bash script which the script name to call the binary in the `/bin/core` directory
> +    # thus wrapping `/bin/bsc` messes up the scriptname detection in it.
> +    wrapProgram $out/bin/core/bsc \

Maybe $out/share/bluespec? I sadly cannot think of a package right now which is similar.
