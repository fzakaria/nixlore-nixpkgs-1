From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: let systemd setup /etc/machine-id
Date: Tue, 16 Jul 2024 08:34:07 +0000
Message-ID: <327552.rc1678986637@nixpkgs.nixlore.dev>
In-Reply-To: <327552.rc1678861575@nixpkgs.nixlore.dev>
References: <327552@nixpkgs.nixlore.dev> <327552.rc1678861575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327552#discussion_r1678986637
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
> @@ -125,14 +125,6 @@ ln -sfn "$systemConfig" /run/booted-system
>  @shell@ @postBootCommands@
>  
>  
> -# Ensure systemd doesn't try to populate /etc, by forcing its first-boot

Looks like we don't even build in firstboot by default: https://github.com/nixos/nixpkgs/blob/04b5c34ff31e123d196eaaf605570e606626ade9/pkgs/os-specific/linux/systemd/default.nix#L106. Should we add an assertion that firstboot is not enabled?
