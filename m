From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaynotificationcenter: fix default configuration file paths
Date: Sun, 03 Mar 2024 12:24:08 +0000
Message-ID: <292992.rc1510253748@nixpkgs.nixlore.dev>
In-Reply-To: <292992.rc1510250782@nixpkgs.nixlore.dev>
References: <292992@nixpkgs.nixlore.dev> <292992.rc1510250782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292992#discussion_r1510253748
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/swaynotificationcenter/default.nix b/pkgs/applications/misc/swaynotificationcenter/default.nix
> @@ -77,6 +77,7 @@ stdenv.mkDerivation (finalAttrs: rec {
>    postPatch = ''
>      chmod +x build-aux/meson/postinstall.py
>      patchShebangs build-aux/meson/postinstall.py
> +    sed "s#\"/usr/local/etc/xdg/swaync#\"$out/etc/xdg/swaync#" -i src/functions.vala

> we don't even have explicitly dependency on gnused

Not strictly true: https://nixos.org/manual/nixpkgs/unstable/#sec-tools-of-stdenv

But yes, `substituteInPlace` is preferable for its clarity
