From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epapirus-icon-theme: drop
Date: Tue, 17 Jun 2025 03:32:37 +0000
Message-ID: <417002.rc2151250332@nixpkgs.nixlore.dev>
In-Reply-To: <417002.patch.d30e4fe6f25f@nixpkgs.nixlore.dev>
References: <417002@nixpkgs.nixlore.dev> <417002.patch.d30e4fe6f25f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417002#discussion_r2151250332
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/papirus-icon-theme/package.nix b/pkgs/by-name/pa/papirus-icon-theme/package.nix
> @@ -28,27 +26,24 @@ stdenvNoCC.mkDerivation rec {
> [...]
> -      breeze-icons
> -      hicolor-icon-theme
> -    ]
> -    ++ lib.optional withElementary [
> -      elementary-icon-theme
> -    ];
> +  propagatedBuildInputs = [
> +    kdePackages.breeze-icons

`breeze-icons` comes from `kdePackages` instead of `plasma5Packages` now. Not sure if this breaks anything.
