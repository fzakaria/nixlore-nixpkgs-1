From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xscreensaver: Add service module and suid wrapper patch
Date: Wed, 15 Nov 2023 20:16:49 +0000
Message-ID: <267697.rc1394745818@nixpkgs.nixlore.dev>
In-Reply-To: <267697.patch.9b4e2fe5e088@nixpkgs.nixlore.dev>
References: <267697@nixpkgs.nixlore.dev> <267697.patch.9b4e2fe5e088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267697#discussion_r1394745818
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xs/xscreensaver/package.nix b/pkgs/by-name/xs/xscreensaver/package.nix
> @@ -26,6 +26,11 @@
>  , systemd
>  , forceInstallAllHacks ? false
>  , withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd
> +, nixosTests
> +
> +  # This is only included in the rare case it needs to be tuned, or if you want
> +  # to exclude it altogether (just set to empty string)
> +, withWrapperPrefix ? null

Do not use `null`.
