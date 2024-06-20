From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unstoppableswap: init at 0.6.3
Date: Thu, 20 Jun 2024 11:56:02 +0000
Message-ID: <296637.rc1647457578@nixpkgs.nixlore.dev>
In-Reply-To: <296637.patch.dcbb1a00b352@nixpkgs.nixlore.dev>
References: <296637@nixpkgs.nixlore.dev> <296637.patch.dcbb1a00b352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296637#discussion_r1647457578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unstoppableswap/package.nix b/pkgs/by-name/un/unstoppableswap/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +        --add-flags $out/lib/node_modules/unstoppableswap-gui/dist/main/main.js
> +
> +    mkdir -p $out/lib/node_modules/build/bin
> +    ln -s ${lib.getBin tor}/bin/tor $out/lib/node_modules/build/bin/tor
> +    ln -s ${lib.getBin xmr-btc-swap}/bin/swap $out/lib/node_modules/build/bin/swap
> +
> +    install -Dm444 ../../assets/icons/512x512.png $out/share/icons/hicolor/512x512/apps/UnstoppableSwap.png
> +    install -Dm444 "${desktopItem}/share/applications/"* -t $out/share/applications

Please use copyDesktopItems instead
