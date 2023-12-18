From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.11: RAID devices don't appear in stage 1, boot failure
Date: Mon, 18 Dec 2023 17:15:02 +0000
Message-ID: <272393.c1861098831@nixpkgs.nixlore.dev>
In-Reply-To: <272393@nixpkgs.nixlore.dev>
References: <272393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272393#issuecomment-1861098831
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann I booted back into 23.11 with `boot.shell_on_fail`.  I was able to get a shell in stage 1 and poke around.

All of the internal disks have appropriate device entries in `/dev/disk`, but there are no `md` entries.  Also, `mdadm --assemble --scan --verbose` shows no arrays found.  If I use `mdadm --examine` on the devices I know are array members mdadm recognizes them correctly.  But mdadm refuses to detect the members on its own.

Interestingly enough I was able to manually assemble the arrays and mount them under `/mnt-root`.

At this point I don't know how to proceed.  I'm not familiar with how stage 1 detects and mounts RAIDs so I don't know how to debug this.  Any pointers?
