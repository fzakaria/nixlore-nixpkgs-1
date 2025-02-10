From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] matlab: init at R2024b
Date: Mon, 10 Feb 2025 12:09:42 +0000
Message-ID: <356831.rc1948943671@nixpkgs.nixlore.dev>
In-Reply-To: <356831.patch.c9742f6200d5@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev> <356831.patch.c9742f6200d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831#discussion_r1948943671
X-GitHub-Login: ShamrockLee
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

The unpack phase doesn't apply in-place to `src`; the latter is read-only in the build sandbox. Are you trying to use the files unpacked into the build directory or use `$src` directly?
