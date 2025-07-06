From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-wallpaperengine: 0-unstable-2024-11-08 -> 0-unstable-2025-05-17
Date: Sun, 06 Jul 2025 01:56:19 +0000
Message-ID: <422800.rc2187888475@nixpkgs.nixlore.dev>
In-Reply-To: <422800.patch.0e1c45ba203e@nixpkgs.nixlore.dev>
References: <422800@nixpkgs.nixlore.dev> <422800.patch.0e1c45ba203e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422800#discussion_r2187888475
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-wallpaperengine/package.nix b/pkgs/by-name/li/linux-wallpaperengine/package.nix
> @@ -85,19 +94,28 @@ stdenv.mkDerivation rec {
> [...]
> +  '';
> +
> +  preFixup = ''
> +    find $out/share/linux-wallpaperengine -type f -exec file {} \; | grep 'ELF' | cut -d: -f1 | while read -r elf_file; do
> +      patchelf --shrink-rpath --allowed-rpath-prefixes "$NIX_STORE" "$elf_file"
> +    done
> +    patchelf --set-rpath "${lib.makeLibraryPath finalAttrs.buildInputs}:$out/share/linux-wallpaperengine" $out/share/linux-wallpaperengine/linux-wallpaperengine
>    '';

I'm sorry if I don't understand the reason behind this (maybe "hardening the reproducibility") but I'm not sure whether it's actually needed to convolute this. Or did something break?
