From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: update to python3.12, fix build
Date: Sun, 07 Jul 2024 19:45:30 +0000
Message-ID: <325292.rc1667753110@nixpkgs.nixlore.dev>
In-Reply-To: <325292.patch.4dbf1080fdf6@nixpkgs.nixlore.dev>
References: <325292@nixpkgs.nixlore.dev> <325292.patch.4dbf1080fdf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325292#discussion_r1667753110
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -111,7 +112,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> -  patches = [ ./draco.patch ] ++ lib.optional stdenv.isDarwin ./darwin.patch;
> +  patches = [
> +    ./draco.patch
> +    # https://projects.blender.org/blender/blender/pulls/121636
> +    (fetchpatch {
> +      url = " https://projects.blender.org/blender/blender/commit/ae35b5758791bebb21741f9b505b9fca347ae50e.patch";

```suggestion
      url = "https://projects.blender.org/blender/blender/commit/ae35b5758791bebb21741f9b505b9fca347ae50e.patch";
```
