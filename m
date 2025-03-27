From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {tdb,samba}: fix cross-build for x86_64-freebsd
Date: Thu, 27 Mar 2025 23:37:27 +0000
Message-ID: <387401.rc2017722739@nixpkgs.nixlore.dev>
In-Reply-To: <387401.patch.c01d0f67b378@nixpkgs.nixlore.dev>
References: <387401@nixpkgs.nixlore.dev> <387401.patch.c01d0f67b378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387401#discussion_r2017722739
X-GitHub-Login: Ericson2314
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

I hate to be a nit-picker, but now the parens are no longer needed either.
