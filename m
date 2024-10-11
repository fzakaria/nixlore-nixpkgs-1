From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnvidia-container: 1.9.0 -> 1.16.2
Date: Fri, 11 Oct 2024 09:44:00 +0000
Message-ID: <347867.rc1796709775@nixpkgs.nixlore.dev>
In-Reply-To: <347867.patch.60b56abc6df0@nixpkgs.nixlore.dev>
References: <347867@nixpkgs.nixlore.dev> <347867.patch.60b56abc6df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347867#discussion_r1796709775
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnvidia-container/package.nix b/pkgs/by-name/li/libnvidia-container/package.nix
> @@ -103,10 +125,14 @@ stdenv.mkDerivation rec {
>    postInstall =
>      let
>        inherit (addDriverRunpath) driverLink;
> -      libraryPath = lib.makeLibraryPath [ "$out" driverLink "${driverLink}-32" ];
> +      libraryPath = lib.makeLibraryPath [
> +        "$out"
> +        driverLink
> +        "${driverLink}-32"

Note on legacy: as noted above, on 32-bit `hostPlatform`s this would evaluate into `/run/opengl-driver-32-32`
