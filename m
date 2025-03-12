From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openmpi: fix wrapperData on darwin platform
Date: Wed, 12 Mar 2025 14:26:09 +0000
Message-ID: <389036.rc1991622695@nixpkgs.nixlore.dev>
In-Reply-To: <389036.patch.2e4add7d1862@nixpkgs.nixlore.dev>
References: <389036@nixpkgs.nixlore.dev> <389036.patch.2e4add7d1862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389036#discussion_r1991622695
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -240,29 +238,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    remove-references-to -t "''${!outputDev}" $out/bin/mpirun
> +    remove-references-to -t "''${!outputDev}" $(readlink -f $out/lib/libopen-pal${stdenv.hostPlatform.extensions.library})
>  
> -      # The path to the wrapper is hard coded in libopen-pal.so, which we just cleared.
> -      wrapProgram "''${!outputDev}/bin/opal_wrapper" \
> -        --set OPAL_INCLUDEDIR "''${!outputDev}/include" \
> -        --set OPAL_PKGDATADIR "''${!outputDev}/share/openmpi"
> -    '';

I just checked, and this change is justified no matter what is the value of `outputs` (and I am aware that I committed these conditionals :)). Hence, could you put it in a separate commit please? A separate commit that doesn't even change the outputs.
