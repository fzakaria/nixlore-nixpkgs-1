From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: compile with harfbuzz
Date: Sun, 04 Feb 2024 12:21:17 +0000
Message-ID: <283527.rc1477302438@nixpkgs.nixlore.dev>
In-Reply-To: <283527.patch.bb6e8320e5fa@nixpkgs.nixlore.dev>
References: <283527@nixpkgs.nixlore.dev> <283527.patch.bb6e8320e5fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283527#discussion_r1477302438
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -463,6 +465,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (enableFeature withGme "libgme")
>      (enableFeature withGnutls "gnutls")
>      (enableFeature withGsm "libgsm")
> +    (enableFeature withHarfbuzz "libharfbuzz")

this breaks compiling on versions older than 6.1

```suggestion
  ] ++ optionals (versionAtLeast finalAttrs.version "6.1") [
    (enableFeature withHarfbuzz "libharfbuzz")
  ] ++ [
```
