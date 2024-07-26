From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Fri, 26 Jul 2024 09:00:21 +0000
Message-ID: <324127.rc1692739034@nixpkgs.nixlore.dev>
In-Reply-To: <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.patch.2900bc2f17e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1692739034
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -0,0 +1,316 @@
> [...]
> +      ''
> +        mkdir $out
> +        url="https://web.archive.org/web/20240724153050/http://download.geonames.org/export/dump"
> +        ${lib.getExe curl} -Lo ./cities500.zip "$url/cities500.zip"
> +        ${lib.getExe curl} -Lo $out/admin1CodesASCII.txt "$url/admin1CodesASCII.txt"
> +        ${lib.getExe curl} -Lo $out/admin2Codes.txt "$url/admin2Codes.txt"
> +        ${lib.getExe curl} -Lo $out/ne_10m_admin_0_countries.geojson \
> +          https://raw.githubusercontent.com/nvkelso/natural-earth-vector/v5.1.2/geojson/ne_10m_admin_0_countries.geojson

This link is not stable.
