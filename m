From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Fri, 14 Feb 2025 21:14:23 +0000
Message-ID: <360151.rc1956723209@nixpkgs.nixlore.dev>
In-Reply-To: <360151.patch.90c8b98330cc@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev> <360151.patch.90c8b98330cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#discussion_r1956723209
X-GitHub-Login: numinit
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

All this logic will be way simpler if we just check for whether the archive exists after it's been filtered for the correct arch and OS 😄
