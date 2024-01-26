From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacedrive: 0.1.4 -> 0.2.0
Date: Fri, 26 Jan 2024 00:06:30 +0000
Message-ID: <283567.rc1467095627@nixpkgs.nixlore.dev>
In-Reply-To: <283567.patch.52327353a034@nixpkgs.nixlore.dev>
References: <283567@nixpkgs.nixlore.dev> <283567.patch.52327353a034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283567#discussion_r1467095627
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spacedrive/package.nix b/pkgs/by-name/sp/spacedrive/package.nix
> @@ -69,9 +69,9 @@ else appimageTools.wrapType2 {
> [...]
>  
>        # Install .desktop files
> -      install -Dm444 ${appimageContents}/spacedrive.desktop -t $out/share/applications
> +      install -Dm444 ${appimageContents}/com.spacedrive.desktop -t $out/share/applications
>        install -Dm444 ${appimageContents}/spacedrive.png -t $out/share/pixmaps
> -      substituteInPlace $out/share/applications/spacedrive.desktop \
> +      substituteInPlace $out/share/applications/com.spacedrive.desktop \
>          --replace 'Exec=AppRun --no-sandbox %U' 'Exec=spacedrive'

```
$ cat results/spacedrive/share/applications/com.spacedrive.desktop | grep ^Exec
Exec=usr/bin/spacedrive
```
