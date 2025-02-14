From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Fri, 14 Feb 2025 21:23:38 +0000
Message-ID: <360151.rc1956733316@nixpkgs.nixlore.dev>
In-Reply-To: <360151.rc1956723209@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev> <360151.rc1956723209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#discussion_r1956733316
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/compose-android-packages.nix b/pkgs/development/mobile/androidenv/compose-android-packages.nix
> @@ -26,10 +26,36 @@
> [...]
> +      || system == "aarch64-darwin";
> +  includeEmulatorInternal = lib.warnIf (!supportedBinariesInternal && includeEmulator)
> +    "Emulators are not supported for ${stdenv.hostPlatform.system}"
> +    (supportedBinariesInternal && includeEmulator);
> +  includeSystemImagesInternal = lib.warnIf (!supportedBinariesInternal && includeSystemImages)
> +    "SystemImages are not supported for ${stdenv.hostPlatform.system}"
> +    (supportedBinariesInternal && includeSystemImages);
> +  includeNDKInternal =  lib.warnIf (!supportedBinariesInternal && includeNDK)

my problem with that approach is all the "all" tags! if we filter for a specific arch-os, and it doesn't exist, then should be take the "all" or should we go with null?! I probably need more time to play around with these!!
