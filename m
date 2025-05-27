From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome & nixos/gdm: migration out of x11
Date: Tue, 27 May 2025 15:57:01 +0000
Message-ID: <392804.rc2109592162@nixpkgs.nixlore.dev>
In-Reply-To: <392804.patch.0b504d027a80@nixpkgs.nixlore.dev>
References: <392804@nixpkgs.nixlore.dev> <392804.patch.0b504d027a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392804#discussion_r2109592162
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
> @@ -333,9 +366,17 @@ in
> [...]
> +      services.desktopManager.gnome.sessionPath =
> +        let
> +          mandatoryPackages = [
> +            pkgs.gnome-shell
> +          ];
> +          optionalPackages = [
> +            pkgs.gnome-shell-extensions
> +          ];

This has been removed in https://github.com/NixOS/nixpkgs/commit/4a1b162c1637a73b5dc327cbc5e6c95a249c574f.
