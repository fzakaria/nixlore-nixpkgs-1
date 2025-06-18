From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow disabling zfs `devNodes` (i.e. disabling the `-d` flag during `zpool import`)
Date: Wed, 18 Jun 2025 17:05:59 +0000
Message-ID: <364159.c2985065446@nixpkgs.nixlore.dev>
In-Reply-To: <364159@nixpkgs.nixlore.dev>
References: <364159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364159#issuecomment-2985065446
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for this behaviour was that, at least at the time I implemented the behaviour, importing from /dev can fail if there's a missing device and the device names changed; e.g. if /dev/sdc fails, and /dev/sdd therefore gets relabelled as /dev/sdc, ZFS will attempt to import sdd under the assumption it's the missing device -- and will error out.

Newer version of ZFS use libblkid, and might no longer have this issue.

I'll run a test and find out if we can change the default.
