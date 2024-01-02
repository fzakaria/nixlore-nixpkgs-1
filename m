From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndi: 5.5.2 -> 5.6.0
Date: Tue, 02 Jan 2024 13:36:12 +0000
Message-ID: <272073.rc1439455431@nixpkgs.nixlore.dev>
In-Reply-To: <272073.patch.1b25a006dc5f@nixpkgs.nixlore.dev>
References: <272073@nixpkgs.nixlore.dev> <272073.patch.1b25a006dc5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272073#discussion_r1439455431
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ndi/default.nix b/pkgs/development/libraries/ndi/default.nix
> @@ -2,6 +2,11 @@
>  
>  let
>    versionJSON = lib.importJSON ./version.json;
> +  ndiPlatform =
> +    if stdenv.isAarch64 then "aarch64-rpi4-linux-gnueabi"
> +    else if stdenv.isAarch32 then "arm-rpi2-linux-gnueabihf"
> +    else if stdenv.isi686 then "i686-linux-gnu"
> +    else "x86_64-linux-gnu";

If we set platforms explicitly, we should probably not fallback to x86_64-linux here.

```suggestion
    else if stdenv.isx86_64 then "x86_64-linux-gnu"
    else throw "....";
```
