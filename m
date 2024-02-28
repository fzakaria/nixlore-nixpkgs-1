From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Yuzu: Only compile with -msse4.1 if on x64
Date: Wed, 28 Feb 2024 23:19:48 +0000
Message-ID: <292167.rc1506790097@nixpkgs.nixlore.dev>
In-Reply-To: <292167.patch.46fbd894a87c@nixpkgs.nixlore.dev>
References: <292167@nixpkgs.nixlore.dev> <292167.patch.46fbd894a87c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292167#discussion_r1506790097
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/yuzu/mainline.nix b/pkgs/applications/emulators/yuzu/mainline.nix
> @@ -131,7 +131,7 @@ stdenv.mkDerivation(finalAttrs: {
>    ];
>  
>    # Does some handrolled SIMD
> -  env.NIX_CFLAGS_COMPILE = "-msse4.1";
> +  env.NIX_CFLAGS_COMPILE = if stdenv.targetPlatform.sse4_2Support then "-msse4.1" else "";

```suggestion
  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.targetPlatform.sse4_2Support "-msse4.1";
```
