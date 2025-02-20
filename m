From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libftdi: Rework udev rules and init module
Date: Thu, 20 Feb 2025 21:28:36 +0000
Message-ID: <383534.rc1964364216@nixpkgs.nixlore.dev>
In-Reply-To: <383534.rc1964353660@nixpkgs.nixlore.dev>
References: <383534@nixpkgs.nixlore.dev> <383534.rc1964353660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383534#discussion_r1964364216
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
> +      --replace 'GROUP="ftdi"' 'GROUP="ftdi", TAG+="uaccess"'

oops Good catch!
