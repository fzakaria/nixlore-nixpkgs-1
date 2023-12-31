From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Sun, 31 Dec 2023 11:00:02 +0000
Message-ID: <276997.rc1438864613@nixpkgs.nixlore.dev>
In-Reply-To: <276997.patch.4b1dcd356d0d@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev> <276997.patch.4b1dcd356d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#discussion_r1438864613
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +, gawk
> +, makeBinaryWrapper
> +, icoutils
> +, copyDesktopItems
> +, makeDesktopItem
> +}:
> +
> +stdenv.mkDerivation rec {

We try to avoid the `rec`, and in the case of `mkDerivation` you can do something like this instead:
```suggestion
stdenv.mkDerivation (finalAttrs: {
```
don't forget the closing `)`.
You can then use finalAttrs.var which is more explicit and less dependent on context.
