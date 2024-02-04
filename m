From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: unstable-2022-11-06 -> 1.2.0, resholve
Date: Sun, 04 Feb 2024 23:34:58 +0000
Message-ID: <285233.rc1477498146@nixpkgs.nixlore.dev>
In-Reply-To: <285233.patch.cee13123c01a@nixpkgs.nixlore.dev>
References: <285233@nixpkgs.nixlore.dev> <285233.patch.cee13123c01a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285233#discussion_r1477498146
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xdg-utils/default.nix b/pkgs/tools/X11/xdg-utils/default.nix
> @@ -15,73 +16,250 @@ let
> [...]
> -      --replace "mimeopen" "${perlPackages.FileMimeInfo}/bin/mimeopen"
> -
> -    substituteInPlace $out/bin/xdg-mime \
> -      --replace "/usr/bin/file" "${file}/bin/file"
> -
> -    substituteInPlace $out/bin/xdg-email \
> -      --replace "/bin/echo" "${coreutils}/bin/echo" \
> -      --replace "gdbus" "${glib}/bin/gdbus"

This must be brought back otherwise xdg-open fails with a missing command when forcing xdg-open through the portal with the ``xdg.portal.xdgOpenUsePortal`` option.


```
/run/current-system/sw/bin/xdg-open: line 877: gdbus: command not found
```

https://github.com/nix-community/kde2nix/pull/46

https://github.com/NixOS/nixpkgs/pull/286391
