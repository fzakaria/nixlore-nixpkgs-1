From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Lomiri shell package, modules & tests: init
Date: Tue, 12 Mar 2024 17:45:53 +0000
Message-ID: <292872.rc1521890975@nixpkgs.nixlore.dev>
In-Reply-To: <292872.rc1521407705@nixpkgs.nixlore.dev>
References: <292872@nixpkgs.nixlore.dev> <292872.rc1521407705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292872#discussion_r1521890975
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/applications/lomiri/default.nix b/pkgs/desktops/lomiri/applications/lomiri/default.nix
> @@ -0,0 +1,288 @@
> [...]
> +    #substituteInPlace plugins/AccountsService/CMakeLists.txt \
> +    #  --replace-fail 'CMAKE_INSTALL_DATADIR' 'CMAKE_INSTALL_FULL_DATADIR'
> +
> +    # NixOS-ify
> +
> +    # Use Nix flake instead of Canonical's Ubuntu logo
> +    rm qml/Launcher/graphics/home.svg
> +    ln -s ${./lomiri-launcher-logo.svg} qml/Launcher/graphics/home.svg

Ah right. Using `${nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake-white.svg` *works*, but the icon is displayed abit squished.

![image](https://github.com/NixOS/nixpkgs/assets/23431373/2b79c950-9a6c-4a7e-97f8-bb0c9c0b92f2)

This is because none of the snowflake graphics have correct dimensions. They should all have widths that are equal to their heights & the XDG icon directories they're in, but none of them have that.

https://github.com/NixOS/nixos-artwork/issues/42

```
/nix/store/9v1j72wdckazf1301lag60kapx0zcxcv-nixos-icons-2021-02-24/share/icons/hicolor/32x32/apps/nix-snowflake-white.png PNG 32x28 32x28+0+0 8-bit Grayscale Gray 929B 0.000u 0:00.000
/nix/store/9v1j72wdckazf1301lag60kapx0zcxcv-nixos-icons-2021-02-24/share/icons/hicolor/128x128/apps/nix-snowflake-white.png PNG 128x111 128x111+0+0 8-bit Grayscale Gray 4159B 0.000u 0:00.000
/nix/store/9v1j72wdckazf1301lag60kapx0zcxcv-nixos-icons-2021-02-24/share/icons/hicolor/scalable/apps/nix-snowflake-white.svg SVG 535x464 535x464+0+0 16-bit sRGB 6695B 0.000u 0:00.007
```

I guess having it squished would be fine, but it just really bothered me to look at that all the time…
