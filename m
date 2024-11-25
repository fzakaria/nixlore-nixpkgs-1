From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipbus-uhal: init at 2.8.16
Date: Mon, 25 Nov 2024 15:16:51 +0000
Message-ID: <357608.rc1856796702@nixpkgs.nixlore.dev>
In-Reply-To: <357608.r2458715870@nixpkgs.nixlore.dev>
References: <357608@nixpkgs.nixlore.dev> <357608.r2458715870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357608#discussion_r1856796702
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/fpga/ipbus-uhal/uhal.nix b/pkgs/development/embedded/fpga/ipbus-uhal/uhal.nix
> @@ -0,0 +1,79 @@
> [...]
> +    patchShebangs config/Makefile.macros
> +  '';
> +  #set various env variable in-case shell is output
> +  setupHook = ./shell-env.sh;
> +
> +  buildPhase = ''
> +    make Set=uhal
> +  '';

```suggestion
  makeFlags = [ "Set=uhal" ];
```
