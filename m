From: "james-atkins" <james-atkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] matlab: init at R2024b
Date: Mon, 10 Feb 2025 21:09:44 +0000
Message-ID: <356831.rc1949896398@nixpkgs.nixlore.dev>
In-Reply-To: <356831.rc1948943671@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev> <356831.rc1948943671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831#discussion_r1949896398
X-GitHub-Login: james-atkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matlab/package.nix b/pkgs/by-name/ma/matlab/package.nix
> @@ -0,0 +1,242 @@
> [...]
> +          { dontUnpack = true; }
> +        else
> +          # Assume this is an ISO image from requireFile: need to unpack
> +          {
> +            nativeBuildInputs = [ libarchive ];
> +            unpackCmd = "bsdtar -vxf $curSrc";
> +            sourceRoot = ".";
> +          };

Thanks! I've pushed some commits which I think addresses this. Could you have a look?
