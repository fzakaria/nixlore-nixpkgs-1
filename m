From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] matlab: init at R2024b
Date: Tue, 11 Feb 2025 08:40:20 +0000
Message-ID: <356831.rc1950434599@nixpkgs.nixlore.dev>
In-Reply-To: <356831.rc1948943671@nixpkgs.nixlore.dev>
References: <356831@nixpkgs.nixlore.dev> <356831.rc1948943671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356831#discussion_r1950434599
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

As for the ISO unpacking logic, the assumption and implementation seem hard to discover if we just buried them in the source code.

How about we drop them and document the overriding in the Nixpkgs Manual with an example of using the ISO image instead? If it is necessary to provide such support in the implementation, we should make it explicit by guarding it with an overridable switch (e.g., `self.isISOSource`)
