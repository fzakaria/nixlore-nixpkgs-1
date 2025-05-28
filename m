From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epson_201310w: init at 1.0.1
Date: Wed, 28 May 2025 20:03:58 +0000
Message-ID: <411842.rc2112656746@nixpkgs.nixlore.dev>
In-Reply-To: <411842.patch.23b852ddd3bf@nixpkgs.nixlore.dev>
References: <411842@nixpkgs.nixlore.dev> <411842.patch.23b852ddd3bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411842#discussion_r2112656746
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson_201310w/package.nix b/pkgs/by-name/ep/epson_201310w/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +      tar -zxf epson-inkjet-printer-filter-1.0.2.tar.gz
> +      substituteInPlace epson-inkjet-printer-201310w-1.0.1/ppds/EPSON_L120.ppd --replace "/home/epson/projects/PrinterDriver/P2/_rpmbuild/SOURCES/epson-inkjet-printer-201310w-1.0.1/watermark" "$out/watermark"
> +      cd epson-inkjet-printer-filter-1.0.2
> +    '';
> +
> +    preConfigure = ''
> +      chmod +x configure
> +      export LDFLAGS="$LDFLAGS -Wl,--no-as-needed"

This looks super strange. Should be part of build flags if possible
