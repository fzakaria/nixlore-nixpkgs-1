From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor flashprog
Date: Wed, 06 Mar 2024 19:50:53 +0000
Message-ID: <291897.rc1515076220@nixpkgs.nixlore.dev>
In-Reply-To: <291897.rc1513464500@nixpkgs.nixlore.dev>
References: <291897@nixpkgs.nixlore.dev> <291897.rc1513464500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291897#discussion_r1515076220
X-GitHub-Login: felixsinger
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

libgpio is specific to Linux. The isLinux condition needs to stay. I think this can be marked as resolved. I can't do that though.
