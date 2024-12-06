From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosModules.MooseFS: Improve
Date: Fri, 06 Dec 2024 15:04:00 +0000
Message-ID: <360140.rc1873480138@nixpkgs.nixlore.dev>
In-Reply-To: <360140.patch.b3429b3ed3dc@nixpkgs.nixlore.dev>
References: <360140@nixpkgs.nixlore.dev> <360140.patch.b3429b3ed3dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360140#discussion_r1873480138
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/moosefs.nix b/nixos/modules/services/network-filesystems/moosefs.nix
> @@ -66,40 +46,37 @@ let
> [...]
>          enable = lib.mkOption {
>            type = lib.types.bool;
>            description = ''
> -            Enable Moosefs master daemon.
> -
> -            You need to run `mfsmaster-init` on a freshly installed master server to
> -            initialize the `DATA_PATH` directory.
> +            Enable MooseFS master daemon. The service will automatically initialize on first run.

This is quite dangerous and I would advise against automatically initializing the master's meta directory. Assume that you have accidentally not mounted the metadata directory on startup. This would result in your chunk servers starting to discard your data or at least end up an inconsistent state.
IMHO initialization should be a deliberate act. I wrote the init-script for exactly that reason.
