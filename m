From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiveris: init at 5.5.3
Date: Mon, 28 Apr 2025 12:28:54 +0000
Message-ID: <361701.rc2063555598@nixpkgs.nixlore.dev>
In-Reply-To: <361701.patch.f4ec001723a2@nixpkgs.nixlore.dev>
References: <361701@nixpkgs.nixlore.dev> <361701.patch.f4ec001723a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361701#discussion_r2063555598
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiveris/package.nix b/pkgs/by-name/au/audiveris/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +    cat << EOF >"$out/share/applications/audiveris.desktop"
> +    [Desktop Entry]
> +    Name=Audiveris Music Scanner
> +    GenericName=Optical Music Recognition
> +    Keywords=OMR
> +    Categories=Audio
> +    Type=Application
> +    Exec=$out/bin/audiveris

```suggestion
    Exec=audiveris
```
This is preferred #308324.
Even better would be to use createDesktopItem and copyDesktopItems.
