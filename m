From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmtp: fix built against `gettext-0.25`
Date: Mon, 30 Jun 2025 07:08:08 +0000
Message-ID: <421167.rc2174376558@nixpkgs.nixlore.dev>
In-Reply-To: <421167.rc2174353133@nixpkgs.nixlore.dev>
References: <421167@nixpkgs.nixlore.dev> <421167.rc2174353133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421167#discussion_r2174376558
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmtp/package.nix b/pkgs/by-name/li/libmtp/package.nix
> @@ -41,7 +56,7 @@ stdenv.mkDerivation rec {
>  
>    propagatedBuildInputs = [ libusb1 ];
>  
> -  preConfigure = "NOCONFIGURE=1 ./autogen.sh";
> +  preConfigure = "autopoint -f; NOCONFIGURE=1 ./autogen.sh";

Sounds good. Switched to command per line
