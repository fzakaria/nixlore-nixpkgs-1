From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.skytemple-ssb-emulator: 1.8.0 -> 1.8.1
Date: Tue, 04 Mar 2025 17:56:51 +0000
Message-ID: <386984.rc1979949088@nixpkgs.nixlore.dev>
In-Reply-To: <386984.patch.c5cd965e341b@nixpkgs.nixlore.dev>
References: <386984@nixpkgs.nixlore.dev> <386984.patch.c5cd965e341b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386984#discussion_r1979949088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skytemple-ssb-emulator/default.nix b/pkgs/development/python-modules/skytemple-ssb-emulator/default.nix
> @@ -1,75 +1,94 @@
> [...]
> -  cargoDeps = rustPlatform.importCargoLock {
> -    lockFile = ./Cargo.lock;
> -    outputHashes = {
> -      "skytemple_rust-1.8.1" = "sha256-KtMqgUOlyF02msQRouE4NpvCHqahY+aRiRV9P32ASqg=";
> -    };
> +  # Otherwise, fails with:
> +  # [-Wimplicit-function-declaration] and [-Wint-conversion] errors
> +  # https://github.com/SkyTemple/desmume-rs/pull/38

Is someone somewhere setting Werror? if so nuke it.
