From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appium-inspector: init at 2024.3.1
Date: Tue, 27 Feb 2024 15:15:31 +0000
Message-ID: <286487.rc1504417902@nixpkgs.nixlore.dev>
In-Reply-To: <286487.patch.11a38e6cc597@nixpkgs.nixlore.dev>
References: <286487@nixpkgs.nixlore.dev> <286487.patch.11a38e6cc597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286487#discussion_r1504417902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/appium-inspector/package.nix b/pkgs/by-name/ap/appium-inspector/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    cp './package.json' "$out/share/appium-inspector/package.json"
> +
> +    # executable wrapper
> +    makeWrapper '${electron}/bin/electron' "$out/bin/appium-inspector" \
> +      --add-flags "$out/share/appium-inspector/dist/main.js" \
> +      --set NODE_ENV production
> +
> +    ln -s "${desktopItem}/share/applications" "$out/share/applications"

Please use copyDesktopItems instead
