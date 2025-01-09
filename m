From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clevis does not decrypt non-root partitions using TPM2 at boot
Date: Thu, 09 Jan 2025 09:23:31 +0000
Message-ID: <357755.c2579561044@nixpkgs.nixlore.dev>
In-Reply-To: <357755@nixpkgs.nixlore.dev>
References: <357755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357755#issuecomment-2579561044
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I think your workaround only works because of luck. :P You're trying to have the file system unlocked and mounted in stage 2 instead of stage 1. NixOS's clevis integration doesn't support this. We really should have included some kind of assertion error or something to let you know this isn't not supposed to work at all. If you set `fileSystems."/run/media/nitin/Storage".neededForBoot = true;` on the file system, that might fix it, though the fact that you have the mountpoint under `/run` might cause some further problems since `/run` probably isn't correctly mounted under `/sysroot` in stage 1 at this time during boot.

> Also, using UUID=... does not work. Only /dev/disk/by-uuid/... works.

That's this bug: https://github.com/NixOS/nixpkgs/issues/317901
