From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mautrix-discord: init
Date: Tue, 06 Feb 2024 07:36:40 +0000
Message-ID: <284421.rc1479332266@nixpkgs.nixlore.dev>
In-Reply-To: <284421.patch.803085133bdb@nixpkgs.nixlore.dev>
References: <284421@nixpkgs.nixlore.dev> <284421.patch.803085133bdb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284421#discussion_r1479332266
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
> @@ -0,0 +1,157 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;

you should avoid this kind of use of with to address https://github.com/NixOS/nixpkgs/issues/208242 for this module.

use inherits where you find yourself excessively reusing `lib.foo`
