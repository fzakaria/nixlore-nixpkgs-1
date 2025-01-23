From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkquake: install a desktop file
Date: Thu, 23 Jan 2025 10:48:30 +0000
Message-ID: <358161.rc1926770798@nixpkgs.nixlore.dev>
In-Reply-To: <358161.patch.fce0852e7726@nixpkgs.nixlore.dev>
References: <358161@nixpkgs.nixlore.dev> <358161.patch.fce0852e7726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358161#discussion_r1926770798
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quakespasm/vulkan.nix b/pkgs/games/quakespasm/vulkan.nix
> @@ -64,18 +66,37 @@ stdenv.mkDerivation rec {
> [...]
>    installPhase = ''
> +    runHook preInstall
> +
>      mkdir -p "$out/bin"
>      cp vkquake "$out/bin"
> +
> +    mkdir -p $out/share/icons/hicolor/256x256/apps
> +    cp ../Misc/vkQuake_256.png $out/share/icons/hicolor/256x256/apps/vkquake.png

```suggestion
    install -D ../Misc/vkQuake_256.png "$out/share/icons/hicolor/256x256/apps/vkquake.png"
```
