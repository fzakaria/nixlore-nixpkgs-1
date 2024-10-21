From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccid: properly build with new meson build files
Date: Mon, 21 Oct 2024 09:57:20 +0000
Message-ID: <350153.rc1808462519@nixpkgs.nixlore.dev>
In-Reply-To: <350153.rc1808375764@nixpkgs.nixlore.dev>
References: <350153@nixpkgs.nixlore.dev> <350153.rc1808375764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350153#discussion_r1808462519
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/ccid/package.nix b/pkgs/by-name/cc/ccid/package.nix
> @@ -23,13 +25,13 @@ stdenv.mkDerivation rec {
> [...]
> +      "'$out/pcsc/drivers'"
>    '';
>  
> -  configureFlags = [
> -    "--enable-twinserial"
> -    "--enable-serialconfdir=${placeholder "out"}/etc/reader.conf.d"
> -    "--enable-ccidtwindir=${placeholder "out"}/pcsc/drivers/serial"
> -    "--enable-usbdropdir=${placeholder "out"}/pcsc/drivers"

The first option is not needed as it is enabled by the meson flag below.
The other two are handled by the substitute.
