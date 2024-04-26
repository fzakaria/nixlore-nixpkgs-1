From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapper: 0.5.2 -> 0.6.0; clean up and move to finalAttrs
Date: Fri, 26 Apr 2024 14:15:43 +0000
Message-ID: <306548.rc1581102251@nixpkgs.nixlore.dev>
In-Reply-To: <306548.patch.df998dfb81a5@nixpkgs.nixlore.dev>
References: <306548@nixpkgs.nixlore.dev> <306548.patch.df998dfb81a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306548#discussion_r1581102251
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/clapper/default.nix b/pkgs/applications/video/clapper/default.nix
> @@ -58,29 +55,25 @@ stdenv.mkDerivation rec {
> [...]
> -    cp ${src}/data/icons/*.svg $out/share/icons/hicolor/scalable/apps/
> -    cp ${src}/data/icons/*.svg $out/share/icons/hicolor/symbolic/apps/
> +    patchShebangs --build build-aux/meson/postinstall.py
>    '';
>  
>    meta = with lib; {
> -    description = "A GNOME media player built using GJS with GTK4 toolkit and powered by GStreamer with OpenGL rendering. ";
> +    description = "A GNOME media player built using GJS with GTK4 toolkit and powered by GStreamer with OpenGL rendering";

```suggestion
    description = "A GNOME media player built using GTK4 toolkit and powered by GStreamer with OpenGL rendering";
```
