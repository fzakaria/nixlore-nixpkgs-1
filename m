From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunacy: init at 9.4.2.5022
Date: Tue, 02 Jan 2024 07:20:09 +0000
Message-ID: <278108.rc1439201244@nixpkgs.nixlore.dev>
In-Reply-To: <278108.rc1439185721@nixpkgs.nixlore.dev>
References: <278108@nixpkgs.nixlore.dev> <278108.rc1439185721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278108#discussion_r1439201244
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunacy/package.nix b/pkgs/by-name/lu/lunacy/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +    patchelf \
> +      --replace-needed liblttng-ust.so.0 liblttng-ust.so \
> +      $out/lib/lunacy/libcoreclrtraceptprovider.so
> +
> +    # Prepare the desktop icon, the upstream icon is 200x200 but the hicolor theme does not
> +    # support this resolution. Nearest sizes are 192x192 and 256x256.
> +    ${imagemagick}/bin/convert "opt/icons8/lunacy/Assets/LunacyLogo.png" -resize 192x192 lunacy.png

There is only one `.svg` file and that's for one of the file types, unfortunately. We have to downscale the icon because otherwise it will not be displayed as-is (upstream hard-codes the path to the .png instead of putting it into `/usr/share/icons/hicolor`).
