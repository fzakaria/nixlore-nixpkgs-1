From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {tdb,samba}: fix cross-build for x86_64-freebsd
Date: Wed, 28 May 2025 21:29:22 +0000
Message-ID: <387401.rc2112787152@nixpkgs.nixlore.dev>
In-Reply-To: <387401.rc2017722739@nixpkgs.nixlore.dev>
References: <387401@nixpkgs.nixlore.dev> <387401.rc2017722739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387401#discussion_r2112787152
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/td/tdb/package.nix b/pkgs/by-name/td/tdb/package.nix
> @@ -51,10 +69,15 @@ stdenv.mkDerivation rec {
> [...]
> -    ];
> +      (
> +        if (stdenv.hostPlatform.emulatorAvailable buildPackages) then
> +          "--cross-execute=${stdenv.hostPlatform.emulator buildPackages}"
> +        else
> +          "--cross-answers=answers"
> +      )
> +    ]);

Dunno how I missed this. Fixed.
