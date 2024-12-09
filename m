From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parabolic: 2024.5.0 -> 2024.11.1
Date: Mon, 09 Dec 2024 23:18:15 +0000
Message-ID: <363469.rc1876896738@nixpkgs.nixlore.dev>
In-Reply-To: <363469.patch.4f94109ed469@nixpkgs.nixlore.dev>
References: <363469@nixpkgs.nixlore.dev> <363469.patch.4f94109ed469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363469#discussion_r1876896738
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parabolic/package.nix b/pkgs/by-name/pa/parabolic/package.nix
> @@ -1,77 +1,82 @@
> [...]
> -    gdk-pixbuf
> +    libxmlxx5
>    ];
>  
> -  postPatch = ''
> -    substituteInPlace NickvisionTubeConverter.Shared/Linux/org.nickvision.tubeconverter.desktop.in --replace '@EXEC@' "NickvisionTubeConverter.GNOME"
> +  cmakeFlags = [
> +    "-DUI_PLATFORM=gnome"

```suggestion
    (lib.cmakeFeature "UI_PLATFORM" "gnome")
```
We should also support the Qt version, but that can wait for a follow up
