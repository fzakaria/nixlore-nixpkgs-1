From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustls-ffi: 0.10.0 -> 0.13.0
Date: Sat, 20 Apr 2024 19:24:53 +0000
Message-ID: <305391.rc1573378392@nixpkgs.nixlore.dev>
In-Reply-To: <305391.patch.248ffcefe6c4@nixpkgs.nixlore.dev>
References: <305391@nixpkgs.nixlore.dev> <305391.patch.248ffcefe6c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305391#discussion_r1573378392
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -59,6 +59,11 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-b+oqrGpGEPvQQAr7C83b5yWKZMY/H2jlhV68DGWXEM0=";
>    };
>  
> +  patches = lib.optionals rustlsSupport [
> +    # https://github.com/curl/curl/issues/13200 and https://github.com/curl/curl/issues/13248
> +    ./rustls-build-fix.patch
> +  ];

~I don't understand why yet, but if I remove the `lib.optionals rustlsSupport` gating on this `nix-build -A rustls-ffi.tests` appears to work.~ Edit: I might have declared success too soon, I'm in a long build cycle now.

That makes _some_ sense in that the "configure: error: TLS not detected" error you observe (and that I can reproduce) would be what I would expect to happen if you used a pkg-config build without the fixes from the patches.
