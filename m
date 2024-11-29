From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] epson-escpr: 1.7.20 -> 1.8.5
Date: Fri, 29 Nov 2024 23:20:00 +0000
Message-ID: <326489.rc1863988654@nixpkgs.nixlore.dev>
In-Reply-To: <326489.patch.2e3023cf4a03@nixpkgs.nixlore.dev>
References: <326489@nixpkgs.nixlore.dev> <326489.patch.2e3023cf4a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326489#discussion_r1863988654
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epson-escpr/package.nix b/pkgs/by-name/ep/epson-escpr/package.nix
> @@ -12,19 +13,28 @@ in stdenv.mkDerivation {
> [...]
>    patches = [ ./cups-filter-ppd-dirs.patch ];
>  
>    buildInputs = [ cups ];
>  
> +  unpackPhase = ''
> +    runHook preUnpack
> +
> +    ${lib.getBin rpm}/bin/rpm2cpio $src | ${lib.getBin cpio}/bin/cpio -idmv

please add rpm and cpio to nativeBuildInputs instead to ensure cross splicing works correctly
