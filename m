From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grow-partition: Resize partition online instead of in initrd
Date: Mon, 16 Oct 2023 19:52:02 +0000
Message-ID: <261449.rc1361199001@nixpkgs.nixlore.dev>
In-Reply-To: <261449.patch.80a578580fae@nixpkgs.nixlore.dev>
References: <261449@nixpkgs.nixlore.dev> <261449.patch.80a578580fae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261449#discussion_r1361199001
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/grow-partition.nix b/nixos/modules/system/boot/grow-partition.nix
> @@ -16,29 +16,22 @@ with lib;
> [...]
> -
> -    boot.initrd.postDeviceCommands = ''
> -      rootDevice="${config.fileSystems."/".device}"
> -      if waitDevice "$rootDevice"; then
> +    systemd.services.growpart = {
> +      wantedBy = [ "-.mount" ];
> +      after = [ "-.mount" "systemd-repart.service" ];
> +      before = [ "systemd-growfs-root.service" "systemd-repart.service" ]; # such that not two things write to the partition table at the same time

You have this both before and after `systemd-repart.service`. Can't it only be one or the other?
