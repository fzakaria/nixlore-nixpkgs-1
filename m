From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] duplicati: 2.1.0.2 -> 2.1.0.5
Date: Sun, 29 Jun 2025 08:15:13 +0000
Message-ID: <412906.rc2173642990@nixpkgs.nixlore.dev>
In-Reply-To: <412906.patch.c8ca634107be@nixpkgs.nixlore.dev>
References: <412906@nixpkgs.nixlore.dev> <412906.patch.c8ca634107be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412906#discussion_r2173642990
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duplicati/package.nix b/pkgs/by-name/du/duplicati/package.nix
> @@ -2,55 +2,83 @@
> [...]
> +    _fileName = with finalAttrs; "duplicati-${version}_${channel}_${buildDate}-${_platform}-cli";
> +    # nix hash convert --to sri "sha256:`nix-prefetch-url --unpack https://updates.duplicati.com/stable/duplicati-2.1.0.5_stable_2025-03-04-linux-arm64-cli.zip`"
> +    _fileHashForSystem = {
> +      "armv7l-linux" = "sha256-FQQ07M0rwvxNkHPW6iK5WBTKgFrZ4LOP4vgINfmtq4k=";
> +      "x86_64-linux" = "sha256-1QspF/A3hOtqd8bVbSqClJIHUN9gBrd18J5qvZJLkQE=";
> +      "aarch64-linux" = "sha256-mSNInaCkNf1MBZK2M42SjJnYRtB5SyGMvSGSn5oH1Cs=";
> +    };
> +  in

I would recommend you to have this `let`-`in` before `stdenv.mkDerivation`.
It would greatly reduce the diff.
