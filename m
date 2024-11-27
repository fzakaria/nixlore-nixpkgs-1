From: "joealsubash" <joealsubash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipbus-uhal: init at 2.8.16
Date: Wed, 27 Nov 2024 12:37:29 +0000
Message-ID: <357608.rc1860587722@nixpkgs.nixlore.dev>
In-Reply-To: <357608.rc1856796113@nixpkgs.nixlore.dev>
References: <357608@nixpkgs.nixlore.dev> <357608.rc1856796113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357608#discussion_r1860587722
X-GitHub-Login: joealsubash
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

Yes, you're right. 
However original uhal developers opted for these custom paths. Decided to stick to these custom paths so that current non-nix users of the package (if they choose to use the nixpkgs version) know where to look for the uhal stuff since they're used to these uhal standard paths.
If this makes it non-compliant I am happy to change to `$out/bin` and `$out/include`.
