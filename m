From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-verge-rev: fix wrong patch for lib/; add missing patch for kde
Date: Fri, 03 Jan 2025 04:44:19 +0000
Message-ID: <368754.rc1901462584@nixpkgs.nixlore.dev>
In-Reply-To: <368754.rc1901419264@nixpkgs.nixlore.dev>
References: <368754@nixpkgs.nixlore.dev> <368754.rc1901419264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368754#discussion_r1901462584
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
> @@ -32,7 +34,11 @@ rustPlatform.buildRustPackage {
> [...]
>  
>        substituteInPlace $cargoDepsCopy/sysproxy-*/src/linux.rs \
> -        --replace-fail '"gsettings"' '"${glib.bin}/bin/gsettings"'
> +        --replace-fail '"gsettings"' '"${glib.bin}/bin/gsettings"' \
> +        --replace-fail '"kreadconfig5"' '"${libsForQt5.kconfig}/bin/kreadconfig5"' \
> +        --replace-fail '"kreadconfig6"' '"${kdePackages.kconfig}/bin/kreadconfig6"' \
> +        --replace-fail '"kwriteconfig5"' '"${libsForQt5.kconfig}/bin/kwriteconfig5"' \
> +        --replace-fail '"kwriteconfig6"' '"${kdePackages.kconfig}/bin/kwriteconfig6"'

It is for KDE. kwriteconfig is not in PATH even though use kde on nixos.
