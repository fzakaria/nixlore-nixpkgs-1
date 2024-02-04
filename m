From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: compile with harfbuzz
Date: Sun, 04 Feb 2024 12:17:17 +0000
Message-ID: <283527.rc1477301826@nixpkgs.nixlore.dev>
In-Reply-To: <283527.patch.bb6e8320e5fa@nixpkgs.nixlore.dev>
References: <283527@nixpkgs.nixlore.dev> <283527.patch.bb6e8320e5fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283527#discussion_r1477301826
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -47,6 +47,7 @@
>  , withGme ? withFullDeps # Game Music Emulator
>  , withGnutls ? withHeadlessDeps
>  , withGsm ? withFullDeps # GSM de/encoder
> +, withHarfbuzz ? withHeadlessDeps # Needed for drawtext filter

harfbuzz support was only added in 6.1

```suggestion
, withHarfbuzz ? withHeadlessDeps && lib.versionAtLeast version "6.1" # Needed for drawtext filter
```
