From: "funkeleinhorn" <funkeleinhorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Thu, 07 Mar 2024 12:21:14 +0000
Message-ID: <291897.rc1516064869@nixpkgs.nixlore.dev>
In-Reply-To: <291897.rc1513464500@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev> <291897.rc1513464500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#discussion_r1516064869
X-GitHub-Login: funkeleinhorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
> @@ -24,19 +26,29 @@ stdenv.mkDerivation rec {
> [...]
> -    libjaylink
>      libusb1
>    ] ++ lib.optionals (!stdenv.isDarwin) [
> -    libgpiod_1
>      pciutils
> +  ] ++ lib.optionals with_jlink [
> +    libjaylink
> +  ] ++ lib.optionals (stdenv.isLinux && with_gpio) [

I removed the isLinux condition here and set withGpio defaults to true for isLinux and to false otherwise. This way darwin users get an explictit error when setting withGpio to true instead of just ignoring the option. I think this is more transparent to the user.
