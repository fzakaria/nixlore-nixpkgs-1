From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Wed, 28 Feb 2024 22:26:11 +0000
Message-ID: <291897.rc1506746388@nixpkgs.nixlore.dev>
In-Reply-To: <291897.patch.306fe56f63d8@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev> <291897.patch.306fe56f63d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#discussion_r1506746388
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +, libftdi1
> +, libgpiod
> +, libjaylink
> +, libusb1
> +, pciutils
> +, pkg-config
> +, jlinkSupport ? false
> +, gpioSupport ? false

Why not set them as true by default?

Also, let's follow https://github.com/NixOS/rfcs/pull/169 a bit:

```suggestion
, with_jlink ? true
, with_gpio ? true
```
