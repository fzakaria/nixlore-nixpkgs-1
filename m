From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 04:55:51 +0000
Message-ID: <365057.rc1928087415@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc1927911357@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc1927911357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1928087415
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elfutils/package.nix b/pkgs/by-name/el/elfutils/package.nix
> @@ -128,7 +128,7 @@ stdenv.mkDerivation rec {
>        # Versioned symbols are nice to have, but we can do without.
>        (lib.enableFeature (!stdenv.hostPlatform.isMicroBlaze) "symbol-versioning")
>      ]
> -    ++ lib.optional (stdenv.targetPlatform.useLLVM or false) "--disable-demangler"
> +    ++ lib.optional (stdenv.hostPlatform.unwinderlib == "libunwind") "--disable-demangler"

elfutils doesn't get compiled for Darwin so :man_shrugging:
