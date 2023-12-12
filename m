From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix path to stubs in ukify
Date: Tue, 12 Dec 2023 16:55:57 +0000
Message-ID: <273535.rc1424307078@nixpkgs.nixlore.dev>
In-Reply-To: <273535.rc1423167960@nixpkgs.nixlore.dev>
References: <273535@nixpkgs.nixlore.dev> <273535.rc1423167960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273535#discussion_r1424307078
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -243,7 +243,10 @@ stdenv.mkDerivation (finalAttrs: {
>      substituteInPlace src/ukify/ukify.py \
>        --replace \
>        "'readelf'" \
> -      "'${targetPackages.stdenv.cc.bintools.targetPrefix}readelf'"
> +      "'${targetPackages.stdenv.cc.bintools.targetPrefix}readelf'" \
> +      --replace \
> +      "/usr/lib/systemd/boot/efi" \
> +      "$out/lib/systemd/boot/efi"

These don't come from meson, so it wouldn't really help here.

I prefer for the formatting to be consistent with the other replacement here, so I'll leave it as is.
