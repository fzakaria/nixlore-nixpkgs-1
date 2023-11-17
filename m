From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libusbsio: Add darwin support
Date: Fri, 17 Nov 2023 22:25:43 +0000
Message-ID: <267466.rc1397951458@nixpkgs.nixlore.dev>
In-Reply-To: <267466.rc1397382106@nixpkgs.nixlore.dev>
References: <267466@nixpkgs.nixlore.dev> <267466.rc1397382106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267466#discussion_r1397951458
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusbsio/default.nix b/pkgs/development/libraries/libusbsio/default.nix
> @@ -1,4 +1,11 @@
> [...]
> +, pkg-config
> +, libusb1
> +, systemdMinimal
> +, darwin
> +}:
>  let
>    binDirPrefix = if stdenv.isDarwin then "osx_" else "linux_";
>  in

Yes, by passing an empty `BINDIR` in the makeFlags it forces the makefile to put the resulting binary in the `/bin/` folder rather than `/bin/{osx,linux}_$(uname -m)` folder, I figured this was cleaner than using the prefix.

Thanks for catching that one.
