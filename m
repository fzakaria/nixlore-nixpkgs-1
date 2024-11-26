From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipbus-uhal: init at 2.8.16
Date: Tue, 26 Nov 2024 17:46:32 +0000
Message-ID: <357608.rc1858991425@nixpkgs.nixlore.dev>
In-Reply-To: <357608.r2462297135@nixpkgs.nixlore.dev>
References: <357608@nixpkgs.nixlore.dev> <357608.r2462297135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357608#discussion_r1858991425
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/fpga/ipbus-uhal/uhal.nix b/pkgs/development/embedded/fpga/ipbus-uhal/uhal.nix
> @@ -0,0 +1,72 @@
> [...]
> +  configurePhase = ''
> +    echo "PATCHING SHEBANGS"
> +    patchShebangs  uhal/config/install.sh
> +    patchShebangs uhal/tests/setup.sh
> +    patchShebangs scripts/doxygen/api_uhal.sh
> +    patchShebangs config/progress.sh
> +    patchShebangs config/Makefile.macros
> +  '';

You probably can get away with just running patchShebangs recursively on every file. It won't hurt

```suggestion
  preConfigure = ''
    patchShebangs .
  '';
```
