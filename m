From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdrkit: darwin link with CF
Date: Mon, 28 Oct 2024 16:28:14 +0000
Message-ID: <351761.rc1819377266@nixpkgs.nixlore.dev>
In-Reply-To: <351761.patch.0046e1398949@nixpkgs.nixlore.dev>
References: <351761@nixpkgs.nixlore.dev> <351761.patch.0046e1398949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351761#discussion_r1819377266
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/cdrkit/default.nix b/pkgs/tools/cd-dvd/cdrkit/default.nix
> @@ -44,10 +44,8 @@ stdenv.mkDerivation rec {
> [...]
>  
>    postConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
> -    for f in */CMakeFiles/*.dir/link.txt ; do
> -      substituteInPlace "$f" \
> -        --replace "-lrt" "-framework IOKit"
> -    done
> +    substituteInPlace  */CMakeFiles/*.dir/link.txt \
> +      --replace-warn "-lrt" "-framework IOKit -framework CoreFoundation"

Should probably be `--replace-fail`? Although I doubt this package is ever going to change again.
