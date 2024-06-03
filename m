From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knxd: fix cross-compilation
Date: Mon, 03 Jun 2024 20:53:37 +0000
Message-ID: <315681.rc1625038346@nixpkgs.nixlore.dev>
In-Reply-To: <315681.rc1623174728@nixpkgs.nixlore.dev>
References: <315681@nixpkgs.nixlore.dev> <315681.rc1623174728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315681#discussion_r1625038346
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/knxd/default.nix b/pkgs/servers/knxd/default.nix
> @@ -35,8 +36,12 @@ stdenv.mkDerivation rec {
> [...]
> -  configureFlags = lib.optional (!withSystemd) "--disable-systemd"
> -    ++ lib.optional (!withUsb) "--disable-usb";
> +  configureFlags = [
> +    (lib.enableFeature withSystemd "systemd")
> +    (lib.enableFeature withUsb "usb")
> +  ];
> +
> +  CC_FOR_BUILD="${buildPackages.stdenv.cc}/bin/cc";

But `${buildPackages.stdenv.cc}/bin/cc` is a host compiler (what is needed here), while `cc` is a target one.
