From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Sun, 31 Aug 2025 08:16:30 +0000
Message-ID: <404864.c3239906983@nixpkgs.nixlore.dev>
In-Reply-To: <404864@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#issuecomment-3239906983
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this out and it appears to mostly work as expected, so I think this is ready to be merged.

For anyone interested in developing a rootless nspawn flow: I tried using it for rootless containers but the requirements are pretty restrictive: it still requires authentication if the image you're using isn't cryptographically signed by a trusted key for example. I had to put the image in `/var/lib/machines` and give my user permission to write there (so that nspawn could write a lockfile there). 

I got pretty far down the road, but then faild at `Failed to take /etc/passwd lock: Permission denied`. I think this is coming from the chroot once the image is mounted. I've built a DDI image using repart. Not sure what needs fixing next, in case anyone else thinking about this.

@msanft (or anyone else), do you have a working rootless nspawn config to try out?
