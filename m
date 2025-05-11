From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] direwolf: refactor; direwolf-unstable: init at 1.7-unstable-2025-04-29
Date: Sun, 11 May 2025 08:06:32 +0000
Message-ID: <406106.rc2083446777@nixpkgs.nixlore.dev>
In-Reply-To: <406106.patch.d7fbda50e00b@nixpkgs.nixlore.dev>
References: <406106@nixpkgs.nixlore.dev> <406106.patch.d7fbda50e00b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406106#discussion_r2083446777
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/direwolf/package.nix b/pkgs/by-name/di/direwolf/package.nix
> @@ -52,33 +54,35 @@ stdenv.mkDerivation rec {
> [...]
> -        --replace /opt/local/share/direwolf/tocalls.txt $out/share/direwolf/tocalls.txt
> +        --replace-fail /usr/share/direwolf/tocalls.txt ${placeholder "out"}/share/direwolf/tocalls.txt \
> +        --replace-fail /opt/local/share/direwolf/tocalls.txt ${placeholder "out"}/share/direwolf/tocalls.txt
>        substituteInPlace cmake/cpack/direwolf.desktop.in \
> -        --replace 'Terminal=false' 'Terminal=true' \
> -        --replace 'Exec=@APPLICATION_DESKTOP_EXEC@' 'Exec=direwolf'
> -      substituteInPlace src/dwgpsd.c \
> -        --replace 'GPSD_API_MAJOR_VERSION > 11' 'GPSD_API_MAJOR_VERSION > 14'

This substituteInPlace doesn't match anything anymore. I assume this was to handle an incorrect version check, but I lack the context. Regardless, this should be safe to remove since it wasn't doing anything before anyway.
