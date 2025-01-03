From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-verge-rev: fix wrong patch for lib/; add missing patch for kde
Date: Fri, 03 Jan 2025 04:31:36 +0000
Message-ID: <368754.rc1901458602@nixpkgs.nixlore.dev>
In-Reply-To: <368754.rc1901419264@nixpkgs.nixlore.dev>
References: <368754@nixpkgs.nixlore.dev> <368754.rc1901419264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368754#discussion_r1901458602
X-GitHub-Login: HHR2020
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

In case the user uses plasma 5. The sysproxy-rs lib determines the version by `KDE_SESSION_VERSION`, which will not try both version. The source code is [here](https://github.com/zzzgydi/sysproxy-rs/blob/45fffb0cdddb7c2d0ce30300dd72a934bb458c09/src/linux.rs#L239-L243).

There might be other ways, but I don't know for now.
