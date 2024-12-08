From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosModules.MooseFS: Improve
Date: Sun, 08 Dec 2024 16:46:31 +0000
Message-ID: <360140.rc1874951097@nixpkgs.nixlore.dev>
In-Reply-To: <360140.rc1873480138@nixpkgs.nixlore.dev>
References: <360140@nixpkgs.nixlore.dev> <360140.rc1873480138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360140#discussion_r1874951097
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

How about this: we leave init script in place, but add another option to the masters server's conifig: `autoInit => bool`. This can be `false` per default as safe guard against accidents. For your automated roll outs you can set `autoInit = true` and get what you need.
