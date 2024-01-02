From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunacy: init at 9.4.2.5022
Date: Tue, 02 Jan 2024 06:43:56 +0000
Message-ID: <278108.rc1439186319@nixpkgs.nixlore.dev>
In-Reply-To: <278108.patch.e63e189658a3@nixpkgs.nixlore.dev>
References: <278108@nixpkgs.nixlore.dev> <278108.patch.e63e189658a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278108#discussion_r1439186319
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunacy/package.nix b/pkgs/by-name/lu/lunacy/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    patchelf \
> +      --replace-needed liblttng-ust.so.0 liblttng-ust.so \
> +      $out/lib/lunacy/libcoreclrtraceptprovider.so
> +
> +    # Prepare the desktop icon, the upstream icon is 200x200 but the hicolor theme does not
> +    # support this resolution. Nearest sizes are 192x192 and 256x256.
> +    ${imagemagick}/bin/convert "opt/icons8/lunacy/Assets/LunacyLogo.png" -resize 192x192 lunacy.png
> +    install -D lunacy.png "$out/share/icons/hicolor/192x192/apps/lunacy.png"

```suggestion
    install -D lunacy.png "$out/share/icons/hicolor/192x192/apps/${finalAttrs.pname}.png"
```
