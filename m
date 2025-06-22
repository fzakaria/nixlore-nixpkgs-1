From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.pyliblo: switch to pyliblo3 fork
Date: Sun, 22 Jun 2025 07:50:33 +0000
Message-ID: <418925.rc2160254491@nixpkgs.nixlore.dev>
In-Reply-To: <418925.patch.0702aae21760@nixpkgs.nixlore.dev>
References: <418925@nixpkgs.nixlore.dev> <418925.patch.0702aae21760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418925#discussion_r2160254491
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/carla/default.nix b/pkgs/applications/audio/carla/default.nix
> @@ -36,6 +37,14 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-FM/6TtNhDml1V9C5VisjLcZ3CzXsuwCZrsoz4yP3kI8=";
>    };
>  
> +  patches = [
> +    # Enable using the forked pyliblo3 over the unmaintained pyliblo
> +    (fetchpatch {

```suggestion
    (fetchpatch2 {
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#fetching-patches
