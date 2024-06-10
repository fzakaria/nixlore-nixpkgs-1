From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Mon, 10 Jun 2024 01:37:18 +0000
Message-ID: <318647.rc1632485109@nixpkgs.nixlore.dev>
In-Reply-To: <318647.rc1632439050@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev> <318647.rc1632439050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#discussion_r1632485109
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

Although `INSTALLATION_METHOD_PACKAGE_MANAGER` is not in 0.5.1, that'll need the upcoming release.

- `NEXUSMODS_APP_USE_SYSTEM_EXTRACTOR` [exists in 0.5.1](https://github.com/Nexus-Mods/NexusMods.App/blob/v0.5.1/Directory.Build.props#L17C17-L17C51)
- `INSTALLATION_METHOD_PACKAGE_MANAGER` was named `INSTALLATION_METHOD_FLATPAK` [at the time](https://github.com/Nexus-Mods/NexusMods.App/blob/v0.5.1/Directory.Build.props#L27C17-L27C44)

Should we use `INSTALLATION_METHOD_FLATPAK` while waiting for 0.5.2 or should we assume that'll release before this PR is merged?
