From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stlink: set darwin badPlatforms
Date: Sun, 11 Feb 2024 02:24:15 +0000
Message-ID: <287801.rc1485427044@nixpkgs.nixlore.dev>
In-Reply-To: <287801.patch.cac87964a5f9@nixpkgs.nixlore.dev>
References: <287801@nixpkgs.nixlore.dev> <287801.patch.cac87964a5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287801#discussion_r1485427044
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/stlink/default.nix b/pkgs/development/tools/misc/stlink/default.nix
> @@ -55,8 +48,8 @@ in stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "In-circuit debug and programming for ST-Link devices";
>      license = licenses.bsd3;
> -    # upstream says windows, linux/unix but dropped support for macOS in 1.8.0
> -    platforms = platforms.linux; # not sure how to express unix without darwin
> +    platforms = platforms.unix;
> +    badPlatforms = platforms.darwin;

The change is "express unix without darwin" and does not re-allow darwin.
