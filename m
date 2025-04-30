From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate: fix platform-based condition
Date: Wed, 30 Apr 2025 20:21:33 +0000
Message-ID: <403106.rc2069387319@nixpkgs.nixlore.dev>
In-Reply-To: <403106.rc2069127160@nixpkgs.nixlore.dev>
References: <403106@nixpkgs.nixlore.dev> <403106.rc2069127160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403106#discussion_r2069387319
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
> @@ -88,7 +88,7 @@ python.pkgs.buildPythonApplication rec {
>          --replace-fail "/usr/local/lib/vec0" "${lib.getLib sqlite-vec}/lib/vec0${stdenv.hostPlatform.extensions.sharedLibrary}"
>  
>      ''
> -    + lib.optionalString (stdenv.hostPlatform == "x86_64-linux") ''
> +    + lib.optionalString stdenv.hostPlatform.isLinux ''

I would be reluctant to match on rocm-clang, since other packages in the chain could also be unsupported/broken as well. And it needs to be `isx86_64 && isLinux`, because it is also not compatible with i686-linux for some reason.
