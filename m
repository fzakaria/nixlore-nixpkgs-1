From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Yuzu: Only compile with -msse4.1 if on x64
Date: Thu, 29 Feb 2024 15:01:51 +0000
Message-ID: <292167.rc1507729730@nixpkgs.nixlore.dev>
In-Reply-To: <292167.rc1507727065@nixpkgs.nixlore.dev>
References: <292167@nixpkgs.nixlore.dev> <292167.rc1507727065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292167#discussion_r1507729730
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/yuzu/mainline.nix b/pkgs/applications/emulators/yuzu/mainline.nix
> @@ -131,7 +131,7 @@ stdenv.mkDerivation(finalAttrs: {
>    ];
>  
>    # Does some handrolled SIMD
> -  env.NIX_CFLAGS_COMPILE = "-msse4.1";
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.targetPlatform.sse4_2Support "-msse4.1";

It should actually be `hostPlatform.isx86_64` probably, because our "generic x86_64" doesn't actually advertise SSE4, which is why we need to force it here, or Yuzu won't compile.
