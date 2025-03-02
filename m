From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libguestfs-appliance-debian: init at 1.54.1
Date: Sun, 02 Mar 2025 17:51:15 +0000
Message-ID: <381224.rc1976681026@nixpkgs.nixlore.dev>
In-Reply-To: <381224.rc1976260465@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev> <381224.rc1976260465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224#discussion_r1976681026
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libguestfs-appliance-debian/package.nix b/pkgs/by-name/li/libguestfs-appliance-debian/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +        (fetchurl {
> +          url = "${urlPrefix}/dists/testing/main/binary-${arch}/Packages.xz";
> +          hash =
> +            {
> +              "amd64" = "sha256-llPpp2k6wDAHTXFMT24ANUTIcj4SDsE16oc35la4JYk=";
> +              "arm64" = "sha256-EU3tANE/SB9rM1IZw80GT5UyewpWjmfcb35HYd5cHPo=";
> +            }
> +            .${arch};

`arch` is one of these two (see call site of debClosureForArch)
