From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flashrom-stable: fix build due to incompatibility with libgpiod v2 API
Date: Mon, 20 Nov 2023 02:11:35 +0000
Message-ID: <268584.rc1398590171@nixpkgs.nixlore.dev>
In-Reply-To: <268584.patch.0d2085b1626f@nixpkgs.nixlore.dev>
References: <268584@nixpkgs.nixlore.dev> <268584.patch.0d2085b1626f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268584#discussion_r1398590171
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flashrom-stable/default.nix b/pkgs/tools/misc/flashrom-stable/default.nix
> @@ -30,7 +31,14 @@ stdenv.mkDerivation rec {
>      libjaylink
>      libusb1
>    ] ++ lib.optionals (!stdenv.isDarwin) [
> -    libgpiod
> +    # Incompatible with libgpiod v2 API
> +    (libgpiod.overrideAttrs (old: rec {

How about adding a libgpiod16 or something in the top level, and using that as a depedency?
