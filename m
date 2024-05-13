From: "danjujan" <danjujan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openmpi: 4.1.6 -> 5.0.3
Date: Mon, 13 May 2024 08:34:46 +0000
Message-ID: <275796.rc1598084352@nixpkgs.nixlore.dev>
In-Reply-To: <275796.patch.2b1202279df9@nixpkgs.nixlore.dev>
References: <275796@nixpkgs.nixlore.dev> <275796.patch.2b1202279df9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275796#discussion_r1598084352
X-GitHub-Login: danjujan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -88,34 +109,28 @@ stdenv.mkDerivation rec {
> [...]
> -    echo "$dev/share/openmpi/ortecc-wrapper-data.txt"
> -    sed -i 's:compiler=.*:compiler=${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}cc:' \
> -       $dev/share/openmpi/ortecc-wrapper-data.txt
> -
> -    echo "$dev/share/openmpi/mpic++-wrapper-data.txt"
> -    sed -i 's:compiler=.*:compiler=${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}c++:' \
> -       $dev/share/openmpi/mpic++-wrapper-data.txt
> +    # default compilers should be indentical to the compilers at build time

```suggestion
    # default compilers should be identical to the compilers at build time
```
