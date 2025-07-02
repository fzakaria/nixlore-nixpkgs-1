From: "presto8" <presto8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS auto scrub service fails if a pool is already being scrubbed
Date: Wed, 02 Jul 2025 16:19:12 +0000
Message-ID: <361952.c3028474842@nixpkgs.nixlore.dev>
In-Reply-To: <361952@nixpkgs.nixlore.dev>
References: <361952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361952#issuecomment-3028474842
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coincidentally, the zfs-scrub service just failed on my system yesterday. The cause this time was I was replacing a drive in a mirror, which caused a resilver. Because this is a large drive currently in active use, the resilver took several days.

```
Jul 01 02:22:33 glados systemd[1]: Started ZFS pools scrubbing.
Jul 01 02:22:57 glados zfs-scrub-start[188438]: cannot scrub sloop: currently resilvering
Jul 01 02:22:57 glados systemd[1]: zfs-scrub.service: Main process exited, code=exited, status=1/FAILURE
```
