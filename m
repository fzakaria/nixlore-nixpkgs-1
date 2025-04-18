From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] satisfactorymodmanager: add desktop file
Date: Fri, 18 Apr 2025 23:10:47 +0000
Message-ID: <399826.rc2051234396@nixpkgs.nixlore.dev>
In-Reply-To: <399826.patch.cff40eaf67b2@nixpkgs.nixlore.dev>
References: <399826@nixpkgs.nixlore.dev> <399826.patch.cff40eaf67b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399826#discussion_r2051234396
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satisfactorymodmanager/package.nix b/pkgs/by-name/sa/satisfactorymodmanager/package.nix
> @@ -78,9 +81,26 @@ buildGoModule rec {
> [...]
>      runHook postInstall
>    '';
>  
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "SatisfactoryModManager";
> +      desktopName = "SatisfactoryModManager";
> +      genericName = "Satisfactory Mod Manager";

`name` is for what the `.desktop` file will be called, `desktopName` is for what the `Name=` field will be set to.

Upstream has this desktop file:
```
[Desktop Entry]
Name=Satisfactory Mod Manager
Exec=SatisfactoryModManager %u
Terminal=false
Type=Application
Icon=SatisfactoryModManager
MimeType=x-scheme-handler/smmanager;
Categories=Game;
```

so I think `desktopName` should be the one with spaces in it, and generic name should be removed. (at least if we want to have parity)
