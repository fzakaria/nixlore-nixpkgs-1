From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knxd: fix cross-compilation
Date: Tue, 04 Jun 2024 15:58:35 +0000
Message-ID: <315681.rc1626266090@nixpkgs.nixlore.dev>
In-Reply-To: <315681.patch.76eed12770d1@nixpkgs.nixlore.dev>
References: <315681@nixpkgs.nixlore.dev> <315681.patch.76eed12770d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315681#discussion_r1626266090
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kn/knxd/package.nix b/pkgs/by-name/kn/knxd/package.nix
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

Do `depsBuildBuild = [ buildPackages.stdenv.cc ];` instead to populate the vars
