From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] matlab: init at R2024b
Date: Tue, 11 Feb 2025 08:28:56 +0000
Message-ID: <356831.rc1950419796@nixpkgs.nixlore.dev>
In-Reply-To: <356831.rc1948943671@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev> <356831.rc1948943671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831#discussion_r1950419796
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

> Thanks! I've pushed some commits which I think address this. Could you have a look?

The unpacking logic is now closed to most other programs.

Still, I guess one of the motivations behind the previous implementation is to avoid unnecessary copying of the large binaries downloaded by matlab-package-manager.

To achieve that, I would suggest keeping `dontUnpack = true` and deligating all the unpacking work to the derivation assigned to `src`. The Matlab install command in the install phase can then use `$src` directly. (The ISO file can be unpacked in a derivation constructed with `runCommand`.)
