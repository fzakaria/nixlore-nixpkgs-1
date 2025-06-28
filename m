From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e2fsprogs: support mkfs.ext4 -d with libarchive
Date: Sat, 28 Jun 2025 15:05:43 +0000
Message-ID: <408333.rc2173327097@nixpkgs.nixlore.dev>
In-Reply-To: <408333.patch.4df1e89189c2@nixpkgs.nixlore.dev>
References: <408333@nixpkgs.nixlore.dev> <408333.patch.4df1e89189c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408333#discussion_r2173327097
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e2/e2fsprogs/package.nix b/pkgs/by-name/e2/e2fsprogs/package.nix
> @@ -37,30 +61,35 @@ stdenv.mkDerivation rec {
> [...]
> -        "--disable-libuuid"
> -        "--disable-uuidd"
> -      ]
> -    else
> -      [
> -        "--enable-libuuid --disable-e2initrd-helper"
> -      ];
> +    lib.optionals stdenv.isLinux [

This should stay as stdenv.hostPlatform.isLinux (and below). We had a treewide replacement in that direction recently.
