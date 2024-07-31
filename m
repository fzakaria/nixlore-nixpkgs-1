From: "EzequielRamis" <EzequielRamis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tracy: 0.10 -> 0.11.1 + other changes
Date: Wed, 31 Jul 2024 21:32:06 +0000
Message-ID: <328253.rc1699129374@nixpkgs.nixlore.dev>
In-Reply-To: <328253@nixpkgs.nixlore.dev>
References: <328253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328253#discussion_r1699129374
X-GitHub-Login: EzequielRamis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracy/default.nix b/pkgs/by-name/tr/tracy/default.nix
> @@ -0,0 +1,131 @@
> [...]
> +    ++ lib.optionals (stdenv.isDarwin && lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") [
> +      darwin.apple_sdk.frameworks.UniformTypeIdentifiers
> +    ];
> +
> +  cmakeFlags = [
> +    "-DDOWNLOAD_CAPSTONE=off"
> +    "-DTRACY_STATIC=off"
> +  ] ++ lib.optional (stdenv.isLinux && !withWayland) "-DLEGACY=on";

This flag let me open the native file selector on linux using GTK. Currently it fails.
```nix
++ lib.optional stdenv.isLinux "-DGTK_FILESELECTOR=ON";
```
