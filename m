From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Mon, 10 Jun 2024 01:26:09 +0000
Message-ID: <318647.rc1632481817@nixpkgs.nixlore.dev>
In-Reply-To: <318647.rc1632439050@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev> <318647.rc1632439050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#discussion_r1632481817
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

> or compiled into the program.

I think that's the case. Looking at https://github.com/Nexus-Mods/NexusMods.App/commit/95782f541987b7b6f5fe5bbf09b6c5b57412a944, these are build props not env vars.
