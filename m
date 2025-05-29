From: "nukdokplex" <nukdokplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epson_201310w: init at 1.0.1
Date: Thu, 29 May 2025 13:34:55 +0000
Message-ID: <411842.rc2113961038@nixpkgs.nixlore.dev>
In-Reply-To: <411842.rc2113439499@nixpkgs.nixlore.dev>
References: <411842@nixpkgs.nixlore.dev> <411842.rc2113439499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411842#discussion_r2113961038
X-GitHub-Login: nukdokplex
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

well i fixed +x bit on ppd file, so files are getting +x bit while build, i am not sure this is good idea to remove that bit explicitly
