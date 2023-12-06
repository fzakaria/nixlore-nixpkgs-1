From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 23.11: RAID devices don't appear in stage 1, boot failure
Date: Wed, 06 Dec 2023 14:07:29 +0000
Message-ID: <272393.c1842959362@nixpkgs.nixlore.dev>
In-Reply-To: <272393@nixpkgs.nixlore.dev>
References: <272393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272393#issuecomment-1842959362
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> mdadm shouldn't be necessary to assemble the RAID devices.
> 
> Can you post the output of `cat /proc/mdstat` and `find /dev/disk`?

@ctheune Thank you for taking a look at my issue.  I updated the issue description with more details.

I'm not able to bring the server offline and boot back into NixOS 23.11 right now.  However, the first thing I checked when I was booted into 23.11 was `/proc/mdstat`.  It did not list the missing RAID.  There were also no MD related entries in `/dev/disk`.  The device files for the disk themselves were present and `mdadm --examine` correctly reports they are members of a RAID and correctly shows the UUID of the RAID.
