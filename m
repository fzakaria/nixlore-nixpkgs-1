From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Heroic Games Launcher: 2.14.1 -> 2.15.1
Date: Tue, 20 Aug 2024 09:28:04 +0000
Message-ID: <335737.rc1722998012@nixpkgs.nixlore.dev>
In-Reply-To: <335737.patch.a7c9a1c05a28@nixpkgs.nixlore.dev>
References: <335737@nixpkgs.nixlore.dev> <335737.patch.a7c9a1c05a28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335737#discussion_r1722998012
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
> @@ -90,13 +70,14 @@ in stdenv.mkDerivation rec {
> [...]
>      ln -s \
>        "${gogdl}/bin/gogdl" \
>        "${legendary-gl}/bin/legendary" \
>        "${nile}/bin/nile" \
> -      "${lib.optionalString stdenv.isLinux "${vulkan-helper}/bin/vulkan-helper"}" \
> -      "$out/share/${appName}/build/bin/${binPlatform}"
> +      "${comet-gog}/bin/comet" \
> +      "${vulkan-helper}/bin/vulkan-helper" \

```suggestion
      "${lib.getExe comet-gog}" \
      "${lib.getExe vulkan-helper}" \
```
