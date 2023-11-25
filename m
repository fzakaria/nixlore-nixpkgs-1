From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Sat, 25 Nov 2023 09:13:30 +0000
Message-ID: <269551.rc1404813907@nixpkgs.nixlore.dev>
In-Reply-To: <269551.rc1404811873@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.rc1404811873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1404813907
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/stub-ld.nix b/nixos/modules/config/stub-ld.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +let
> +  inherit (lib) last splitString mkOption types mdDoc mkIf optionals;
> +
> +  message = ''
> +    You seem to be trying to run a dynamically linked executable that
> +    wasn't made for NixOS. This is possible, but not without extra steps,
> +    because NixOS, by design, does not have a global library path.

The larger text could be put into the manual instead and replaced with a link.

All this program really needs to output is:

    Running FHS binaries on NixOS is not supported. Please see <link> for more information.
