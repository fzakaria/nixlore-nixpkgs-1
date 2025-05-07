From: "paulmiro" <paulmiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librespot: Add mdns lib depencency
Date: Wed, 07 May 2025 17:26:54 +0000
Message-ID: <404241.c2859461808@nixpkgs.nixlore.dev>
In-Reply-To: <404241@nixpkgs.nixlore.dev>
References: <404241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404241#issuecomment-2859461808
X-GitHub-Login: paulmiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My call:
> 
> ```
> librespot -n 'Music Laptop'  \
>   --device-type stb  \
>   -b 320  \
>   --backend pulseaudio  \
>   --enable-volume-normalisation  \
>   --zeroconf-port 15353
> ```
> 
> results in this error with the application stopping and discovery not working
> 
> ```
> [2025-05-04T17:33:50Z INFO  librespot] librespot 0.6.0 VERGEN_IDEMPOTENT_OUTPUT (Built on 1980-01-01, Build ID: 315532800, Profile: release)
> [2025-05-04T17:33:50Z ERROR librespot] Credentials are required if discovery and oauth login are disabled.
> ```

I get the same error when I compile without the `with-libmdns` feature.
But with it turned on, discovery works just fine, even when I remove the `mdns` package from `buildInputs`.

The `mdns` package is [an implementation of the mDNS protocol in C](https://github.com/mjansson/mdns).
librespot uses `libmdns`, which is [a separate, pure Rust implementation of the same protocol](https://github.com/librespot-org/libmdns). It gets included automatically by `fetchCargoVendor` at build time, so no need to add anything to `buildInputs`.
