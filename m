From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Tue, 18 Mar 2025 14:06:25 +0000
Message-ID: <365057.rc2001138647@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc2001030681@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc2001030681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r2001138647
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alsa-lib/package.nix b/pkgs/by-name/al/alsa-lib/package.nix
> @@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
>        # order to support apps with 32bit sound running on x86_64 architecture.
>        ./alsa-plugin-conf-multilib.patch
>      ]
> -    ++ lib.optional (stdenv.hostPlatform.useLLVM or false)
> +    ++ lib.optional (stdenv.hostPlatform.linker == "lld")

According to https://nixos.org/manual/nixpkgs/stable/#ssec-cross-platform-parameters, host is the platform where things run. The things we run are being built with a different linker. `crossPlatform` in nixpkgs goes to `hostPlatform` and `targetPlatform`.
