From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] urh: 2.9.6 -> 2.9.8; install desktop file
Date: Thu, 05 Dec 2024 07:37:07 +0000
Message-ID: <357930.rc1870823564@nixpkgs.nixlore.dev>
In-Reply-To: <357930.patch.ed052e8ac2f5@nixpkgs.nixlore.dev>
References: <357930@nixpkgs.nixlore.dev> <357930.patch.ed052e8ac2f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357930#discussion_r1870823564
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ur/urh/package.nix b/pkgs/by-name/ur/urh/package.nix
> @@ -25,12 +28,30 @@ python3Packages.buildPythonApplication rec {
> [...]
> -  postFixup = ''
> -    wrapQtApp $out/bin/urh
> +  # dont double wrap
> +  # https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-double-wrapped
> +  dontWrapGApps = true;
> +  preFixup = ''
> +    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
>    '';

```suggestion
  dontWrapGApps = true;
  dontWrapQtApps = true;
  preFixup = ''
    makeWrapperArgs+=(
      ''${gappsWrapperArgs[@]}
      ''${qtWrapperArgs[@]}
    )
  '';
```
