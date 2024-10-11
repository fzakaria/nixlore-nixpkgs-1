From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnvidia-container: 1.9.0 -> 1.16.2
Date: Fri, 11 Oct 2024 11:28:49 +0000
Message-ID: <347867.rc1796822767@nixpkgs.nixlore.dev>
In-Reply-To: <347867.rc1796709775@nixpkgs.nixlore.dev>
References: <347867@nixpkgs.nixlore.dev> <347867.rc1796709775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347867#discussion_r1796822767
X-GitHub-Login: msanft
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

Good to know! this is definitely wrong then. I think the patch file is fine as-is, but see my comment above for more on that.
