From: "detroyejr" <detroyejr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] positron-bin: 2024.11.0-116 -> 2025.02.0-137
Date: Thu, 13 Feb 2025 04:17:50 +0000
Message-ID: <373551.c2655438779@nixpkgs.nixlore.dev>
In-Reply-To: <373551@nixpkgs.nixlore.dev>
References: <373551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373551#issuecomment-2655438779
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure the best way to pull a PR directly into a nix configuration. Maybe someone else has a good solution for that. I would either checkout the PR with `git/gh` and build the package yourself with `nix-build` or manually apply the few changes yourself. There are [ways to apply PR's to nixpkgs directly](https://github.com/detroyejr/dotfiles/blob/main/patched.nix) but it's not straightforward. If you just want to try out the update, I think this will work:

```nix
{ lib, config, pkgs, ... }:
{
  options = {
    positron.enable = lib.mkEnableOption "positron IDE";
  };
  config = lib.mkIf config.positron.enable {
    home.packages = with pkgs; [
      (positron-bin.overrideAttrs(attrs: {
        src =  fetchurl {
          url = "https://github.com/posit-dev/positron/releases/download/2025.02.0-137/Positron-2025.02.0-137-x64.deb";
          hash = "sha256-Q4dDx4c3nNjoZPtoIkVAlisGShqtz4pIKXVh+5fngaI=";
        };
        installPhase = ''
          runHook preInstall
          mkdir -p "$out/share"
          cp -r usr/share/pixmaps "$out/share/pixmaps"
          cp -r usr/share/positron "$out/share/positron"

          mkdir -p "$out/share/applications"
          install -m 444 -D usr/share/applications/positron.desktop "$out/share/applications/positron.desktop"
          substituteInPlace "$out/share/applications/positron.desktop" \
            --replace-fail \
            "Icon=co.posit.positron" \
            "Icon=$out/share/pixmaps/co.posit.positron.png" \
            --replace-fail \
            "Exec=/usr/share/positron/positron %F" \
            "Exec=$out/share/positron/.positron-wrapped %F" \
            --replace-fail \
            "/usr/share/positron/positron --new-window %F" \
            "$out/share/positron/.positron-wrapped --new-window %F"

          # Fix libGL.so not found errors.
          wrapProgram "$out/share/positron/positron" \
            --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libglvnd ]}"

          mkdir -p "$out/bin"
          ln -s "$out/share/positron/positron" "$out/bin/positron"
          runHook postInstall
        '';
      }))
    ];
  };
}

```

Edit: an easier way to run this would be:

```
export NIXPKGS_ALLOW_UNFREE=1
nix run github:NixOS/nixpkgs/pull/373551/head#positron-bin --impure
```
