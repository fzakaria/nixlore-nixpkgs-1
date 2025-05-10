From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbreak linux v5.10 on x86_64 by disabling OF_OVERLAY
Date: Sat, 10 May 2025 09:12:17 +0000
Message-ID: <405841.rc2083060141@nixpkgs.nixlore.dev>
In-Reply-To: <405841.rc2083059847@nixpkgs.nixlore.dev>
References: <405841@nixpkgs.nixlore.dev> <405841.rc2083059847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405841#discussion_r2083060141
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -1102,7 +1102,8 @@ let
>  
>          # enable support for device trees and overlays
>          OF = option yes;
> -        OF_OVERLAY = option yes;
> +        # OF_OVERLAY breaks v5.10 on x86_64, see https://github.com/NixOS/nixpkgs/issues/403985
> +        OF_OVERLAY = lib.mkIf ((lib.versionAtLeast version "5.15") || (!stdenv.hostPlatform.isx86_64)) (option yes);

Also nixfmt fails
