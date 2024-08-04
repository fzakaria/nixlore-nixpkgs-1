From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fontmake: modernize and add optional dependencies
Date: Sun, 04 Aug 2024 19:54:24 +0000
Message-ID: <332298.rc1703372755@nixpkgs.nixlore.dev>
In-Reply-To: <332298.patch.742be90f80e0@nixpkgs.nixlore.dev>
References: <332298@nixpkgs.nixlore.dev> <332298.patch.742be90f80e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332298#discussion_r1703372755
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fontmake/default.nix b/pkgs/development/python-modules/fontmake/default.nix
> @@ -1,40 +1,62 @@
> [...]
> +
>    pythonImportsCheck = [ "fontmake" ];
>  
> +  passthru.updateScript = gitUpdater { };
> +
>    meta = {
>      description = "Compiles fonts from various sources (.glyphs, .ufo, designspace) into binaries formats (.otf, .ttf)";
>      homepage = "https://github.com/googlefonts/fontmake";

Allows tools (e.g., `nix-update`) to add a link to the changelog to the commit message.

```suggestion
    homepage = "https://github.com/googlefonts/fontmake";
    changelog = "https://github.com/googlefonts/fontmake/releases/tag/v${version}";
```
