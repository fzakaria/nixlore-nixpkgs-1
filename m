From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix array handling in rust hooks
Date: Thu, 11 Jul 2024 23:40:30 +0000
Message-ID: <326365.rc1674824532@nixpkgs.nixlore.dev>
In-Reply-To: <326365.patch.dd59535650a7@nixpkgs.nixlore.dev>
References: <326365@nixpkgs.nixlore.dev> <326365.patch.dd59535650a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326365#discussion_r1674824532
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-check-hook.sh b/pkgs/build-support/rust/hooks/cargo-check-hook.sh
> @@ -28,14 +28,18 @@ cargoCheckHook() {
> [...]
> -              ${argstr} -- \
> +              ${cargoCheckProfileFlag} \
> +              ${cargoCheckNoDefaultFeaturesFlag} \
> +              ${cargoCheckFeaturesFlag} \
> +              --target @rustHostPlatformSpec@ \
> +              --offline \
> +              ${cargoTestFlags} \
> +              ${cargoTestFlagsArray+"${cargoTestFlagsArray[@]}"} \

why not `"${cargoTestFlagsArray[@]}"`?
