From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tracy: 0.10 -> 0.11.1 + other changes
Date: Thu, 01 Aug 2024 20:26:06 +0000
Message-ID: <328253.rc1700802330@nixpkgs.nixlore.dev>
In-Reply-To: <328253.rc1699129374@nixpkgs.nixlore.dev>
References: <328253@nixpkgs.nixlore.dev> <328253.rc1699129374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328253#discussion_r1700802330
X-GitHub-Login: paveloom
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

It works fine for me on GNOME (the GTK4 file chooser is opened). Seems like you are missing a [backend](https://wiki.archlinux.org/title/XDG_Desktop_Portal#List_of_backends_and_interfaces) for the XDG Desktop Portal.

Added an option to use the GTK file selector to the Nix derivation. Note that it is `false` by default, as that's what upstream [expects](https://github.com/wolfpld/tracy/blob/v0.11.0/profiler/CMakeLists.txt#L4).
