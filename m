From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytermusic: remove Cargo.lock
Date: Wed, 23 Apr 2025 20:53:58 +0000
Message-ID: <401217.rc2056858710@nixpkgs.nixlore.dev>
In-Reply-To: <401217.patch.d39bf20d701e@nixpkgs.nixlore.dev>
References: <401217@nixpkgs.nixlore.dev> <401217.patch.d39bf20d701e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401217#discussion_r2056858710
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yt/ytermusic/package.nix b/pkgs/by-name/yt/ytermusic/package.nix
> @@ -15,18 +15,15 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    lockFile = ./Cargo.lock;
> -    outputHashes = {
> -      "rusty_ytdl-0.6.6" = "sha256-htXD8v9Yd7S0iLjP6iZu94tP5KO5vbmkdUybqA7OtlU=";
> -      "symphonia-0.5.4" = "sha256-uf0BbpqtlpZhsnV7Cm8egxjb/fXSINsOANTjDUQ4U9M=";
> -    };
> -  };
> -  postPatch = "cp ${./Cargo.lock} Cargo.lock";
> +  cargoPatches = [ ./time-crate.patch ];

Usually, a comment is added explaining why a patch is required and if it needs to be removed at the next bump.
