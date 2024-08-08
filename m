From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goxlr-utility: 1.1.1 -> 1.1.1-unstable-2024-08-06
Date: Thu, 08 Aug 2024 09:01:07 +0000
Message-ID: <332757.rc1709004328@nixpkgs.nixlore.dev>
In-Reply-To: <332757.patch.eb8268e6cb2b@nixpkgs.nixlore.dev>
References: <332757@nixpkgs.nixlore.dev> <332757.patch.eb8268e6cb2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332757#discussion_r1709004328
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/goxlr-utility/default.nix b/pkgs/tools/audio/goxlr-utility/default.nix
> @@ -45,14 +46,12 @@ rustPlatform.buildRustPackage rec {
> [...]
>      install -Dm644 "daemon/resources/goxlr-utility.png" "$out/share/icons/hicolor/48x48/apps/goxlr-utility.png"
>      install -Dm644 "daemon/resources/goxlr-utility.svg" "$out/share/icons/hicolor/scalable/apps/goxlr-utility.svg"
>      install -Dm644 "daemon/resources/goxlr-utility-large.png" "$out/share/pixmaps/goxlr-utility.png"
>      install -Dm644 "daemon/resources/goxlr-utility.desktop" "$out/share/applications/goxlr-utility.desktop"
>      substituteInPlace $out/share/applications/goxlr-utility.desktop \
> -      --replace /usr/bin $out/bin \
> -      --replace goxlr-launcher goxlr-daemon
> +      --replace /usr/bin $out/bin

```suggestion
      --replace-fail /usr/bin $out/bin
```
