From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosModules.MooseFS: Improve
Date: Sun, 15 Dec 2024 13:27:15 +0000
Message-ID: <360140.rc1885705019@nixpkgs.nixlore.dev>
In-Reply-To: <360140.patch.b3429b3ed3dc@nixpkgs.nixlore.dev>
References: <360140@nixpkgs.nixlore.dev> <360140.patch.b3429b3ed3dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360140#discussion_r1885705019
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/moosefs.nix b/nixos/modules/services/network-filesystems/moosefs.nix
> @@ -205,12 +233,13 @@ in {
> [...]
> +    users = lib.mkIf ( cfg.runAsUser && ( cfg.master.enable || cfg.metalogger.enable || cfg.chunkserver.enable || cfg.cgiserver.enable ) ) {
>        users.moosefs = {
>          isSystemUser = true;
> -        description = "moosefs daemon user";
> +        description = "MooseFS daemon user";
>          group = "moosefs";
> +        home = "/var/lib/mfs";
> +        createHome = true;

Hardcoding `/var/lib/mfs` is actually not meaningful. The moment you set DATA_PATH in the config of any service this directory is unused. It is also not clear to me why we should set this as the home directory for the mfs user.
