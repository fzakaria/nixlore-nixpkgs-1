From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] widevine-cdm: add aarch64 support
Date: Tue, 27 Aug 2024 01:56:14 +0000
Message-ID: <337261.rc1732018919@nixpkgs.nixlore.dev>
In-Reply-To: <337261.patch.e332e2cfb9d5@nixpkgs.nixlore.dev>
References: <337261@nixpkgs.nixlore.dev> <337261.patch.e332e2cfb9d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337261#discussion_r1732018919
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/misc/widevine-cdm.nix b/pkgs/applications/networking/browsers/misc/widevine-cdm.nix
> @@ -1,34 +1,74 @@
> [...]
> -    install -vD libwidevinecdm.so $out/share/google/chrome/WidevineCdm/_platform_specific/linux_x64/libwidevinecdm.so
> +    install -vD libwidevinecdm.so $out/share/google/chrome/WidevineCdm/_platform_specific/linux_${ if stdenv.isAarch64 then "arm64" else "x64" }/libwidevinecdm.so
>  
>      runHook postInstall
>    '';
>  
> +# Accoring to widevine-installer: "Hack because Chromium hardcodes a check for this right now..."
> +  postInstall = if stdenv.isAarch64 then ''

Probably could just use `lib.optionalString`?
