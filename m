From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Sat, 03 Aug 2024 17:26:42 +0000
Message-ID: <331355.rc1702850596@nixpkgs.nixlore.dev>
In-Reply-To: <331355.patch.07db828f9643@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev> <331355.patch.07db828f9643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#discussion_r1702850596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -54,15 +47,15 @@ buildDotnetModule rec {
> [...]
>      touch tests/NexusMods.UI.Tests/WorkspaceSystem/*.verified.png
>    '';
>  
>    makeWrapperArgs = [
> -    "--prefix PATH : ${lib.makeBinPath [desktop-file-utils]}"
> -    "--set APPIMAGE $out/bin/${meta.mainProgram}" # Make associating with nxm links work on Linux
> +    "--prefix PATH : ${lib.makeBinPath [ desktop-file-utils ]}"
> +    "--set APPIMAGE ${placeholder "out"}/bin/${meta.mainProgram}" # Make associating with nxm links work on Linux

```suggestion
    "--set APPIMAGE ${placeholder "out"}/bin/NexusMods.App" # Make associating with nxm links work on Linux
```
