From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipbus-uhal: init at 2.8.16
Date: Wed, 27 Nov 2024 16:01:38 +0000
Message-ID: <357608.rc1860919128@nixpkgs.nixlore.dev>
In-Reply-To: <357608.rc1856796113@nixpkgs.nixlore.dev>
References: <357608@nixpkgs.nixlore.dev> <357608.rc1856796113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357608#discussion_r1860919128
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/fpga/ipbus-uhal/uhal.nix b/pkgs/development/embedded/fpga/ipbus-uhal/uhal.nix
> @@ -0,0 +1,79 @@
> [...]
> +  buildPhase = ''
> +    make Set=uhal
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/opt/cactus/
> +    mkdir -p $out/local/include
> +    make Set=uhal install prefix=$out/opt/cactus includedir=$out/local/include

The thing is that these "custom" paths break some mechanisms inside Nixpkgs that assumes the meaning behind some paths (e.g. lib.getExe assumes binaries are in /bin, multiple-output stuff move /include to a dev output if present, etc.) 

Familiarity with how it's done in other distros is not important here. NixOS is already (intentionally) not FHS-compliant anyway so /opt doesn't really mean anything in particular
