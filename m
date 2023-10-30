From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.inspect: deprecate isEfi
Date: Mon, 30 Oct 2023 09:42:59 +0000
Message-ID: <264297.rc1375929766@nixpkgs.nixlore.dev>
In-Reply-To: <264297.rc1375821969@nixpkgs.nixlore.dev>
References: <264297@nixpkgs.nixlore.dev> <264297.rc1375821969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264297#discussion_r1375929766
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnu-efi/default.nix b/pkgs/development/libraries/gnu-efi/default.nix
> @@ -34,7 +34,9 @@ stdenv.mkDerivation rec {
>      description = "GNU EFI development toolchain";
>      homepage = "https://sourceforge.net/projects/gnu-efi/";
>      license = licenses.bsd3;
> -    platforms = platforms.linux;
> +    platforms = with lib.systems.inspect.patterns; map (pat: pat // isLinux) ([
> +      isArmv6 ] ++ isArmv7 ++ [ isArmv8 isRiscV isx86
> +    ]);

I thought @Ericson2314 wanted to get rid of double strings but maybe I misinterpreted him.
