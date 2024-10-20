From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovito: 3.7.11 -> 3.11.0
Date: Sun, 20 Oct 2024 10:19:05 +0000
Message-ID: <349801.rc1807763380@nixpkgs.nixlore.dev>
In-Reply-To: <349801.patch.ca733c424fd5@nixpkgs.nixlore.dev>
References: <349801@nixpkgs.nixlore.dev> <349801.patch.ca733c424fd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349801#discussion_r1807763380
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ovito/default.nix b/pkgs/applications/graphics/ovito/default.nix
> @@ -48,16 +53,43 @@ mkDerivation rec {
> [...]
> +        desktopName = "ovito";
> +        startupWMClass = "Ovito";
> +        categories = [ "Science" ];
> +      };
> +    in ''
> +      mkdir -p $out/share/applications
> +      substituteAll ${desktopFile}/share/applications/${pname}.desktop $out/share/applications/${pname}.desktop
> +    '';

```suggestion
  # manually create a desktop file
  desktopItems = [ (makeDesktopItem {
        name = "ovito";
        comment= "Open Visualization Tool";
        exec = "ovito";
        icon = "ovito";
        terminal = false;
        startupNotify = false;
        desktopName = "ovito";
        startupWMClass = "Ovito";
        categories = [ "Science" ];
      })];
  
  postInstall = let
      icon = fetchurl {
        url = "https://www.ovito.org/wp-content/uploads/logo_rgb-768x737.png";
        hash = "sha256-FOmIUeXem+4MjavQNag0UIlcR2wa2emJjivwxoJh6fI=";
      };
  in ''
    install -Dm644 ${icon} $out/share/pixmaps/ovito.png
  '';
```
