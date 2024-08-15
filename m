From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wezterm: fix compilation with rust 1.80
Date: Thu, 15 Aug 2024 10:11:34 +0000
Message-ID: <334818.rc1718223569@nixpkgs.nixlore.dev>
In-Reply-To: <334818.patch.91b4c602cc51@nixpkgs.nixlore.dev>
References: <334818@nixpkgs.nixlore.dev> <334818.patch.91b4c602cc51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334818#discussion_r1718223569
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -42,6 +42,10 @@ rustPlatform.buildRustPackage rec {
>      hash = "sha256-Az+HlnK/lRJpUSGm5UKyma1l2PaBKNCGFiaYnLECMX8=";
>    };
>  
> +  cargoPatches = [
> +    ./bump-time-crate.diff
> +  ];
> +

Maybe it would be better to link the Cargo.lock into place like other packages do, so we don't need to commit a Cargo.lock that ends up being patched?
