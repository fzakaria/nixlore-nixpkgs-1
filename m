From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oneVPL for intel gpus
Date: Tue, 05 Dec 2023 19:31:24 +0000
Message-ID: <264621.rc1416185079@nixpkgs.nixlore.dev>
In-Reply-To: <264621.rc1415391508@nixpkgs.nixlore.dev>
References: <264621@nixpkgs.nixlore.dev> <264621.rc1415391508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264621#discussion_r1416185079
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -482,6 +485,10 @@ stdenv.mkDerivation (finalAttrs: {
>      (enableFeature withVorbis "libvorbis")
>      (enableFeature withVmaf "libvmaf")
>      (enableFeature withVpx "libvpx")
> +  ] ++ optionals withVpl [
> +    # temporary use of optionals to avoid big rebuild
> +    (enableFeature withVpl "libvpl")
> +  ] ++ [

In that case, we must keep this an optionals and guard it behind versionAtLeast.

```suggestion
  ] ++ optionals (versionAtLeast version "6.0") [
    (enableFeature withVpl "libvpl")
  ] ++ [
```
