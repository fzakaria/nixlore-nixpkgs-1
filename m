From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] affine: 0.18.1 -> 0.19.6
Date: Tue, 04 Feb 2025 12:44:37 +0000
Message-ID: <376156.rc1941098289@nixpkgs.nixlore.dev>
In-Reply-To: <376156.rc1939757716@nixpkgs.nixlore.dev>
References: <376156@nixpkgs.nixlore.dev> <376156.rc1939757716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376156#discussion_r1941098289
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/affine/package.nix b/pkgs/by-name/af/affine/package.nix
> @@ -35,212 +36,203 @@ let
> [...]
> -    })
> -  )
> -)
> +  desktopItems =
> +    let
> +      inherit (finalAttrs) binName productName;
> +    in
> +    [

It seems that this is better
```nix
let
  ...
  productName = if buildType != "stable" then "AFFiNE-${buildType}" else "AFFiNE";
  binName = lib.toLower productName;
in
stdenv.mkDerivation (finalAttrs: {
})
```
see https://github.com/NixOS/nixpkgs/compare/b4574e4de4886051f04a4d12d7c30788307047b2..441ef8b54034f777d9eb403fc0efd4ed1e93ae9f
