From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] chirpstack-concentratord: init at 4.4.2
Date: Fri, 15 Nov 2024 15:51:05 +0000
Message-ID: <353921.rc1844089573@nixpkgs.nixlore.dev>
In-Reply-To: <353921.rc1841489565@nixpkgs.nixlore.dev>
References: <353921@nixpkgs.nixlore.dev> <353921.rc1841489565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353921#discussion_r1844089573
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chirpstack-concentratord/package.nix b/pkgs/by-name/ch/chirpstack-concentratord/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
> +
> +  meta = {
> +    description = "Concentrator HAL daemon for LoRa gateways";
> +    homepage = "https://www.chirpstack.io/";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.stv0g ];
> +    platforms = [ "aarch64-linux" ];

Its a LoRaWAN gateway which I have been testing on a ARM64 single-board computer.
But I checked, that in fact its just using Linux's SPI/I2C drivers.
So it also works on other architectures.

I tested the build now on:
- aarch64-linux
- x86_64-linux

Fixed in 1ec52f0b996b
