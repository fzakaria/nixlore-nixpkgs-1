From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epson_201310w: init at 1.0.1
Date: Thu, 29 May 2025 08:06:18 +0000
Message-ID: <411842.rc2113439499@nixpkgs.nixlore.dev>
In-Reply-To: <411842.patch.23b852ddd3bf@nixpkgs.nixlore.dev>
References: <411842@nixpkgs.nixlore.dev> <411842.patch.23b852ddd3bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411842#discussion_r2113439499
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson_201310w/package.nix b/pkgs/by-name/ep/epson_201310w/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    rpmextract $src
> +    tar -zxf epson-inkjet-printer-201310w-1.0.1.tar.gz
> +    tar -zxf epson-inkjet-printer-filter-1.0.2.tar.gz
> +    substituteInPlace epson-inkjet-printer-201310w-1.0.1/ppds/EPSON_L120.ppd --replace-fail "/home/epson/projects/PrinterDriver/P2/_rpmbuild/SOURCES/epson-inkjet-printer-201310w-1.0.1/watermark" "$out/watermark"
> +    cd epson-inkjet-printer-filter-1.0.2
> +  '';
> +
> +  postInstall = ''

`so`- and `ppd`-files end up with executable bit set, that's probably not intended.  That probably coming from `cp -a` or from `install`.

Maybe directories can be copied with `cp -r` and single files with `install --mode=0644` (just a suggestion, others might prefer something else).  Only the filter `epson_inkjet_printer_filter` should end up with executable bit set.
