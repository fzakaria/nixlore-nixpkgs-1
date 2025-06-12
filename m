From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciscoPacketTracer8: fix some theming issues
Date: Thu, 12 Jun 2025 18:58:12 +0000
Message-ID: <416174.rc2143422691@nixpkgs.nixlore.dev>
In-Reply-To: <416174.patch.1eec8c13c1a5@nixpkgs.nixlore.dev>
References: <416174@nixpkgs.nixlore.dev> <416174.patch.1eec8c13c1a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416174#discussion_r2143422691
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
> @@ -137,19 +137,26 @@ stdenvNoCC.mkDerivation {
>      mkdir -p $out/bin
>      ln -s ${fhs-env}/bin/${fhs-env.name} $out/bin/packettracer8
>  
> +    mkdir -p $out/share/icons/hicolor/48x48/apps
> +    ln -s ${unwrapped}//opt/pt/art/app.png $out/share/icons/hicolor/48x48/apps/cisco-packet-tracer.png

```suggestion
    ln -s ${unwrapped}/opt/pt/art/app.png $out/share/icons/hicolor/48x48/apps/cisco-packet-tracer.png
```
