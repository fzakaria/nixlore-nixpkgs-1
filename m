From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosModules.MooseFS: Improve
Date: Wed, 18 Dec 2024 16:35:37 +0000
Message-ID: <360140.rc1890531368@nixpkgs.nixlore.dev>
In-Reply-To: <360140.rc1890473182@nixpkgs.nixlore.dev>
References: <360140@nixpkgs.nixlore.dev> <360140.rc1890473182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360140#discussion_r1890531368
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/moosefs.nix b/nixos/modules/services/network-filesystems/moosefs.nix
> @@ -219,28 +246,70 @@ in {
> [...]
> +    systemd.services = lib.mkMerge [
> +      (lib.mkIf cfg.master.enable {
> +        mfs-master = systemdService "master" {
> +          TimeoutStartSec = 1800;
> +          TimeoutStopSec = 1800;
> +          Restart = "on-failure";
> +          User = mfsUser;
> +          preStart = lib.mkIf cfg.master.autoInit "${initTool}/bin/mfsmaster-init";

The options here go into `serviceConfig`, where preStart is ignored. The `preStart` script needs to go into `services.mfs-master.preStart` (instead of `services.mfs-master.serviceConfig.preStart`).
