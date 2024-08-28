From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nexusmods-app: use `finalAttrs`
Date: Wed, 28 Aug 2024 11:45:48 +0000
Message-ID: <336221.rc1734531990@nixpkgs.nixlore.dev>
In-Reply-To: <336221.patch.c8c753d66d91@nixpkgs.nixlore.dev>
References: <336221@nixpkgs.nixlore.dev> <336221.patch.c8c753d66d91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336221#discussion_r1734531990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -54,18 +53,21 @@ buildDotnetModule rec {
>    '';
>  
>    makeWrapperArgs = [
> -    "--prefix PATH : ${lib.makeBinPath [ desktop-file-utils ]}"
> -    "--set APPIMAGE ${placeholder "out"}/bin/${meta.mainProgram}" # Make associating with nxm links work on Linux
> +    "--prefix PATH : ${lib.makeBinPath finalAttrs.runtimeInputs}"
> +    # Make associating with nxm links work on Linux
> +    "--set APPIMAGE ${placeholder "out"}/bin/${finalAttrs.meta.mainProgram}"

```suggestion
    "--set APPIMAGE ${placeholder "out"}/bin/NexusMods.App"
```
