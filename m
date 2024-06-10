From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Mon, 10 Jun 2024 00:13:34 +0000
Message-ID: <318647.rc1632439589@nixpkgs.nixlore.dev>
In-Reply-To: <318647.rc1632439050@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev> <318647.rc1632439050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#discussion_r1632439589
X-GitHub-Login: MattSturgeon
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

@erri120 would it be possible to clarify your publishing docs, to specify if these variables apply when building or when running the app?

_EDIT_ i.e. specify they are build props that should be passed using `dotnet build --property`?
