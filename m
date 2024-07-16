From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: let systemd setup /etc/machine-id
Date: Tue, 16 Jul 2024 08:23:56 +0000
Message-ID: <327552.rc1678971477@nixpkgs.nixlore.dev>
In-Reply-To: <327552.rc1678861575@nixpkgs.nixlore.dev>
References: <327552@nixpkgs.nixlore.dev> <327552.rc1678861575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327552#discussion_r1678971477
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
> @@ -125,14 +125,6 @@ ln -sfn "$systemConfig" /run/booted-system
>  @shell@ @postBootCommands@
>  
>  
> -# Ensure systemd doesn't try to populate /etc, by forcing its first-boot

I think this is only used by `systemd-firstboot.service`. As long as we don't include this unit I **think** things change is fine
