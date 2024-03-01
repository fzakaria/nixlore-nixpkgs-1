From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Yuzu: Only compile with -msse4.1 if on x64
Date: Fri, 01 Mar 2024 01:45:19 +0000
Message-ID: <292167.rc1508389223@nixpkgs.nixlore.dev>
In-Reply-To: <292167.rc1507727065@nixpkgs.nixlore.dev>
References: <292167@nixpkgs.nixlore.dev> <292167.rc1507727065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292167#discussion_r1508389223
X-GitHub-Login: rowanG077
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

I used `hostPlatform.isx86_64`. It feels kinda dangerous but I expect no CPU fast enough to want to run yuzu on doesn't support SSE4.1
