From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome & nixos/gdm: migration out of x11
Date: Tue, 27 May 2025 16:05:12 +0000
Message-ID: <392804.rc2109613864@nixpkgs.nixlore.dev>
In-Reply-To: <392804.rc2109592162@nixpkgs.nixlore.dev>
References: <392804@nixpkgs.nixlore.dev> <392804.rc2109592162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392804#discussion_r2109613864
X-GitHub-Login: JohnRTitor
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

Looks like I have to perform some cleanup. Done.
