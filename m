From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/usbStorage: apply upstream
Date: Thu, 19 Sep 2024 03:50:05 +0000
Message-ID: <284334.c2359919615@nixpkgs.nixlore.dev>
In-Reply-To: <284334@nixpkgs.nixlore.dev>
References: <284334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284334#issuecomment-2359919615
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, the more I look at this and the surrounding kernel patches, the crazier this option is.

1. Now the NixOS option is named incorrectly given that the attr name has changed from `manage_system_start_stop` to `manage_shutdown`.
2. Why is this specific to USB? The kernel patches are for *all* ATA / SCSI drives. But the [original bug report](https://bugzilla.kernel.org/show_bug.cgi?id=205107) *never* figured out why the problem was specific to USB disks.
3. Actually, why are we getting rid of `manage_system_start_stop`? It sounds like both of these attrs do relevant things. Based on [the patch](https://github.com/torvalds/linux/commit/24eca2dce0f8d19db808c972b0281298d0bafe99), it seems like both of these attrs do the exact same thing, except this new one *only* applies during shutdown instead of also during suspend and hibernate.
4. Do other distros do this? I really don't like that we have this thing that's been in flux for a while based on an unresolved upstream bug report that, as far as I can tell, no one actually understands.
