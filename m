From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosModules.MooseFS: Improve
Date: Sun, 15 Dec 2024 13:28:00 +0000
Message-ID: <360140.rc1885705203@nixpkgs.nixlore.dev>
In-Reply-To: <360140.patch.b3429b3ed3dc@nixpkgs.nixlore.dev>
References: <360140@nixpkgs.nixlore.dev> <360140.patch.b3429b3ed3dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360140#discussion_r1885705203
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/moosefs.nix b/nixos/modules/services/network-filesystems/moosefs.nix
> @@ -219,28 +248,73 @@ in {
> [...]
> +      (lib.optionals cfg.master.openFirewall [ 9419 9420 9421 ])
> +      (lib.optional cfg.chunkserver.openFirewall 9422)
> +      (lib.optional (cfg.cgiserver.enable && cfg.cgiserver.openFirewall) cfg.cgiserver.settings.PORT)
> +    ];
> +
> +    systemd.tmpfiles.rules = [
> +      # Base directory for MooseFS
> +      "d /var/lib/mfs 0755 ${mfsUser} ${mfsUser} -"

See my comment above. This needs to be `settings.DATA_PATH` of each service.
