From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple64: add desktop file
Date: Sun, 03 Nov 2024 22:55:37 +0000
Message-ID: <353525.rc1827085560@nixpkgs.nixlore.dev>
In-Reply-To: <353525.patch.1e4b73dad805@nixpkgs.nixlore.dev>
References: <353525@nixpkgs.nixlore.dev> <353525.patch.1e4b73dad805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353525#discussion_r1827085560
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simple64/package.nix b/pkgs/by-name/si/simple64/package.nix
> @@ -91,6 +94,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      genericName = "Nintendo 64 Emulator";
> +      type = "Application";
> +      exec = "simple64-gui";
> +      mimeTypes = [ "application/x-n64-rom" ];
> +      icon = fetchurl {
> +        url = "https://raw.githubusercontent.com/simple64/simple64/v${finalAttrs.version}/simple64-gui/icons/simple64.svg";
> +        hash = "sha256-d5TEq4spbAOQoUKH2COxDUO3DweGBiCQKAS/6izJ54s=";
> +      };

```suggestion
      icon = "simple64";
```
it is not recommended to have store paths in `.desktop` files.

The `.desktop` file automatically searches for the icon at `$out/share/icons/hicolor/scalable/apps/$icon.svg`, so you should install the `.svg` file to that location in `intallPhase` (no need to fetchurl, since you can find the file in the build tree anyway).
