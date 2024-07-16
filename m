From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: let systemd setup /etc/machine-id
Date: Tue, 16 Jul 2024 07:00:55 +0000
Message-ID: <327552.rc1678861575@nixpkgs.nixlore.dev>
In-Reply-To: <327552.patch.2b982b99acda@nixpkgs.nixlore.dev>
References: <327552@nixpkgs.nixlore.dev> <327552.patch.2b982b99acda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327552#discussion_r1678861575
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
> @@ -125,14 +125,6 @@ ln -sfn "$systemConfig" /run/booted-system
>  @shell@ @postBootCommands@
>  
>  
> -# Ensure systemd doesn't try to populate /etc, by forcing its first-boot

What are the consequences of this? Are there a bunch of other etc files it's going to try to create that we don't want it doing?
