From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] azuredatastudio 1.44.1 > 1.47
Date: Fri, 24 Nov 2023 14:24:47 +0000
Message-ID: <269635.rc1404407133@nixpkgs.nixlore.dev>
In-Reply-To: <269635.patch.198a3b3acf3a@nixpkgs.nixlore.dev>
References: <269635@nixpkgs.nixlore.dev> <269635.patch.198a3b3acf3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269635#discussion_r1404407133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/azuredatastudio/default.nix b/pkgs/applications/misc/azuredatastudio/default.nix
> @@ -63,135 +62,134 @@ let
> [...]
> -  version = "1.44.1";
> +    desktopItems = [desktopItem urlHandlerDesktopItem];
>  
> -  desktopItems = [ desktopItem urlHandlerDesktopItem ];
> +    src = fetchurl {
> +      name = "${pname}-${version}.tar.gz";
> +      url = "https://azuredatastudio-update.azurewebsites.net/${version}/linux-x64/stable";
> +      sha256 = "sha256-DglBef+4g9Daj9vpchoyQCMDv2j0EURfLdhzEvw8Jsc=";

```suggestion
    hash = "sha256-DglBef+4g9Daj9vpchoyQCMDv2j0EURfLdhzEvw8Jsc=";
```
