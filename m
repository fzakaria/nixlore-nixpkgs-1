From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Luciole typeface
Date: Thu, 02 Jan 2025 20:27:23 +0000
Message-ID: <370276.c2568337181@nixpkgs.nixlore.dev>
In-Reply-To: <370276@nixpkgs.nixlore.dev>
References: <370276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370276#issuecomment-2568337181
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the package.
```nix
{
  lib,
  fetchurl,
  stdenv,
  runCommand,
  rename,
}:

let
  typefaces = [
    {
      name = "Regular";
      hash = "sha256-GuG778muZ0HUp/Iq4fNENvLfd5mVv9MU68QqFyUNP4o=";
    }
    {
      name = "Bold";
      hash = "sha256-fhQdTi9GBeRjS66i1gZDSyQlegDX8AAPAK8XjvrSTfI=";
    }
    {
      name = "Regular-Italic";
      hash = "sha256-OJlBunrZpdtjW3S97f9D3lTZF0hZepkUEDRtlVHvuHU=";
    }
    {
      name = "Bold-Italic";
      hash = "sha256-qUV0Cj9zB6rTTyQDIFNbIzr8OupP45QL3GZH/Sz+/t8=";
    }
  ];
in

stdenv.mkDerivation {
  pname = "luciole";
  version = "1.0";

  src =
    runCommand "luciole-source"
      {
        nativeBuildInputs = [ rename ];
        env.FILES = builtins.concatStringsSep " " (
          map (
            font:
            (fetchurl {
              url = "https://www.luciole-vision.com/Fichiers/Luciole-${font.name}.ttf";
              curlOptsList = [
                "--referer"
                "https://www.luciole-vision.com/"
              ];
              inherit (font) hash;
            })
          ) typefaces
        );
      }
      ''
        install -m444 -Dt $out $FILES
        rename 's/luciole-source\/.{33}/luciole-source\//' $out/*
      '';

  installPhase = "install -m444 -Dt $out/share/fonts/truetype *.ttf";

  meta = {
    description = "Typeface for visually impaired people";
    longDescription = ''
      Luciole (French for “firefly”) is a new typeface developed explicitly for
      visually impaired people. The result of a two-year collaboration between the
      [*Centre Technique Régional pour la Déficience Visuelle*](http://www.ctrdv.fr/)
      and the type-design studio [*typographies.fr*](http://www.typographies.fr/),
      this project received a grant from the Swiss Ceres Foundation and support from
      the [*DIPHE laboratory at the Université Lumière Lyon 2*](https://diphe.univ-lyon2.fr/).
    '';
    homepage = "https://www.luciole-vision.com/";
    license = lib.licenses.cc-by-40;
    platforms = lib.platforms.all;
    maintainers = with lib.maintainers; [ sigmasquadron ];
  };
}
```
Will open a PR when they reply with the version information.
