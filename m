From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cura-appimage: init at 5.9.0
Date: Wed, 15 Jan 2025 22:24:36 +0000
Message-ID: <372614.rc1917415310@nixpkgs.nixlore.dev>
In-Reply-To: <372614.patch.d7e2aa02b98b@nixpkgs.nixlore.dev>
References: <372614@nixpkgs.nixlore.dev> <372614.patch.d7e2aa02b98b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372614#discussion_r1917415310
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cura-appimage/package.nix b/pkgs/by-name/cu/cura-appimage/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +      args+=("$a")
> +    done
> +    QT_QPA_PLATFORM=xcb GTK_USE_PORTAL=1 exec "${curaAppimageToolsWrapped}/bin/${appimageBinName}" "''${args[@]}"
> +  '';
> +
> +  dontUnpack = true;
> +
> +  nativeBuildInputs = [ copyDesktopItems ];

```suggestion
  nativeBuildInputs = [ copyDesktopItems wrapGappsHook ];
```
Version 3/4 depending on what cura wants. Should fix the crash.
