From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] switch-to-configuration: Better handling of socket-activated units
Date: Tue, 17 Dec 2024 16:11:30 +0000
Message-ID: <359724.rc1888811193@nixpkgs.nixlore.dev>
In-Reply-To: <359724.patch.bc1cfec92030@nixpkgs.nixlore.dev>
References: <359724@nixpkgs.nixlore.dev> <359724.patch.bc1cfec92030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359724#discussion_r1888811193
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
> @@ -535,6 +535,18 @@ in rec {
> [...]
>        };
>  
> +      notSocketActivated = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''
> +          If set, a changed unit is never assumed to be
> +          socket-activated on configuration activation, even if

Technically I think "configuration switch" is more accurate than "configuration activation".
