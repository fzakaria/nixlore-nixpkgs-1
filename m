From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blivet-gui: init at 2.5.0
Date: Sun, 08 Sep 2024 06:09:09 +0000
Message-ID: <276662.rc1749094522@nixpkgs.nixlore.dev>
In-Reply-To: <276662.patch.052b26573d45@nixpkgs.nixlore.dev>
References: <276662@nixpkgs.nixlore.dev> <276662.patch.052b26573d45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276662#discussion_r1749094522
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blivet-gui/package.nix b/pkgs/by-name/bl/blivet-gui/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    substituteInPlace blivetgui/gui_utils.py --replace /usr/share $out/share
> +    substituteInPlace blivet-gui --replace "pkexec blivet-gui-daemon" "pkexec $out/bin/blivet-gui-daemon"
> +    substituteInPlace blivet-gui --replace "pkexec" "${pkexecPath}"
> +  '';
> +
> +  preFixup = ''
> +    makeWrapperArgs+=(--prefix XDG_DATA_DIRS : ${adwaita-icon-theme}/share)
> +  '';

```suggestion
```
