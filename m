From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Mon, 10 Jun 2024 01:36:05 +0000
Message-ID: <318647.rc1632484773@nixpkgs.nixlore.dev>
In-Reply-To: <318647.rc1632439050@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev> <318647.rc1632439050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#discussion_r1632484773
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -51,9 +51,12 @@ buildDotnetModule rec {
> [...]
>    '';
>  
> +  NEXUSMODS_APP_USE_SYSTEM_EXTRACTOR = 1; # Use nixpkgs 7zz executable
> +
>    makeWrapperArgs = [
>      "--prefix PATH : ${lib.makeBinPath [desktop-file-utils]}"
>      "--set APPIMAGE $out/bin/${meta.mainProgram}" # Make associating with nxm links work on Linux
> +    "--set INSTALLATION_METHOD_PACKAGE_MANAGER 1" # Tell the app it's a distro package

[You're right](https://github.com/Nexus-Mods/NexusMods.App/commit/95782f541987b7b6f5fe5bbf09b6c5b57412a944#diff-4fb37a10b38749d0e7315711dbe7a65f3d06e337055721656a8df6bd559ebfedR12). Now to figure out how to set build properties in `buildDotnetModule`. ~~I guess that's in [`dotnetBuildFlags`](https://github.com/NixOS/nixpkgs/blob/cd7ec2419a9a98e9119d64f5b0cbaa069e53c298/doc/languages-frameworks/dotnet.section.md#packaging-a-dotnet-application-packaging-a-dotnet-application).~~
