From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Thu, 08 Aug 2024 11:24:28 +0000
Message-ID: <324911.c2275583096@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2275583096
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, w.r.t garbage collection: Everything works fine if you have Xen enabled, as the script deletes everything and rebuild all entries/UKIs. The issue happens when a user stops using Xen. After disabling the module, the script no longer runs, which means it doesn't garbage-collect the last Xen entries.

This also happens when switching from systemd-boot to GRUB or vice-versa, but it's fine because GRUB won't show systemd-boot entries, and the kernels/initrds are handled in the exact same way. This means there'll be a bit of junk when switching, as systemd's `loader` directory won't be deleted.
Unfortunately, we can't have any junk left over, as systemd-boot will still show the user the Xen entries.

One solution to this is to append a function to `systemd-boot-builder.py` (oh no) that runs `rm -f $bootPartition/loader/entries/xen-*.conf && bootctl cleanup` if Xen isn't enabled.

Another solution is to add a configuration option to the module that can be set to remove the Xen entries at the next system rebuild through another bootBuilder.
