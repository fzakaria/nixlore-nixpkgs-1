From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-discord: init
Date: Thu, 21 Nov 2024 16:48:17 +0000
Message-ID: <355025.rc1852505093@nixpkgs.nixlore.dev>
In-Reply-To: <355025.patch.2a4291f2a1a3@nixpkgs.nixlore.dev>
References: <355025@nixpkgs.nixlore.dev> <355025.patch.2a4291f2a1a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355025#discussion_r1852505093
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
> @@ -0,0 +1,469 @@
> [...]
> +  lib,
> +  ...
> +}:
> +# This module is an adaptation of the module for mautrix-meta in the same directory
> +let
> +  settingsFormat = pkgs.formats.yaml { };
> +
> +  upperConfig = config;

Is this actually necessary? I don't remember the scoping rules well enough to remember if we can just reference `config` directly in the contexts that you are using `upperConfig`.
