From: "erri120" <erri120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Mon, 10 Jun 2024 08:54:11 +0000
Message-ID: <318647.rc1632862683@nixpkgs.nixlore.dev>
In-Reply-To: <318647.rc1632439050@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev> <318647.rc1632439050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#discussion_r1632862683
X-GitHub-Login: erri120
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

> when publishing

`dotnet build` is a generic build command, while `dotnet publish` is a command made specifically for publishing executables. We also use https://github.com/kuiperzone/PupNet-Deploy to create AppImages.

You should consider using `dotnet publish` instead of `dotnet build` if possible, as it allows you to do stuff like AOT compiling, single-file publishing, and stripping unnecessary parts.
