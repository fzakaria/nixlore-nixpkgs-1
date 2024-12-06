From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosModules.MooseFS: Improve
Date: Fri, 06 Dec 2024 19:14:44 +0000
Message-ID: <360140.rc1873866129@nixpkgs.nixlore.dev>
In-Reply-To: <360140.rc1873493602@nixpkgs.nixlore.dev>
References: <360140@nixpkgs.nixlore.dev> <360140.rc1873493602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360140#discussion_r1873866129
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/moosefs.nix b/nixos/modules/services/network-filesystems/moosefs.nix
> @@ -205,42 +213,86 @@ in {
> [...]
> +      (lib.optional cfg.chunkserver.openFirewall 9422)
> +      (lib.optional (cfg.cgiserver.enable && cfg.cgiserver.openFirewall) cfg.cgiserver.settings.PORT)
> +    ];
> +
> +    systemd.tmpfiles.rules = [
> +      # Base directory for MooseFS
> +      "d /var/lib/mfs 0755 ${mfsUser} ${mfsUser} -"
> +      "d /run/mfs 0755 ${mfsUser} ${mfsUser} -"

Not need now because have make a workaround.
