From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipbus-uhal: init at 2.8.16
Date: Mon, 25 Nov 2024 15:15:10 +0000
Message-ID: <357608.rc1856793852@nixpkgs.nixlore.dev>
In-Reply-To: <357608.r2458715870@nixpkgs.nixlore.dev>
References: <357608@nixpkgs.nixlore.dev> <357608.r2458715870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357608#discussion_r1856793852
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/fpga/ipbus-uhal/uhal.nix b/pkgs/development/embedded/fpga/ipbus-uhal/uhal.nix
> @@ -0,0 +1,79 @@
> [...]
> +      control link for particle-physics or other electronics,
> +      by implementing a simple A32/D32 control protocol
> +      for reading and modifying memory-mapped resources
> +      within FPGA-based hardware devices.
> +    '';
> +    lib.platforms = lib.platforms.linux;
> +    lib.homepage = "https://ipbus.web.cern.ch/";
> +    lib.maintainers = [ lib.maintainers.bashsu ];

`meta.lib` doesn't exist
```suggestion
    description = "Software which pairs with ipbus-firmare";
    longDescription = ''
      Software that provide a reliable high-performance
      control link for particle-physics or other electronics,
      by implementing a simple A32/D32 control protocol
      for reading and modifying memory-mapped resources
      within FPGA-based hardware devices.
    '';
    platforms = lib.platforms.linux;
    homepage = "https://ipbus.web.cern.ch/";
    maintainers = [ lib.maintainers.bashsu ];
    mainProgram = "ipbus-uhal";
```
