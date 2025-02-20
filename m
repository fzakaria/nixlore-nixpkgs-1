From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libftdi: Rework udev rules and init module
Date: Thu, 20 Feb 2025 21:37:59 +0000
Message-ID: <383534.rc1964374410@nixpkgs.nixlore.dev>
In-Reply-To: <383534.rc1964368324@nixpkgs.nixlore.dev>
References: <383534@nixpkgs.nixlore.dev> <383534.rc1964368324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383534#discussion_r1964374410
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libftdi1/package.nix b/pkgs/by-name/li/libftdi1/package.nix
> @@ -74,11 +74,14 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      substituteInPlace packages/99-libftdi.rules \
>        --replace-fail 'GROUP="plugdev"' 'GROUP="ftdi"'
> +
> +    substituteInPlace packages/99-libftdi.rules \
> +      --replace-fail 'GROUP="ftdi"' 'GROUP="ftdi", TAG+="uaccess"'

I've thought about it, but the libftdi project doesn't seem to be very active at the moment. Last merged commit is from end 2023 and some patches seem to be stalled. So I don't have lots of hopes that my change gets merged soon. I will keep it in mind though.
