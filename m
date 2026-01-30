From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Fri, 30 Jan 2026 11:42:32 +0000
Message-ID: <404864.c3823275419@nixpkgs.nixlore.dev>
In-Reply-To: <404864@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#issuecomment-3823275419
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, here is a branch where I've written up an entire `vmlinux.h` for systemd. It seems to load eBPF LSMs fine but I haven't tried unpriv containers on it https://github.com/dramforever/nixpkgs/commits/systemd-with-vmlinux-h

I did the same at some point (perhaps even on this PR?) and it worked. For me, this would probably be the favorable way to move forward at the moment. This puts a burden on persons packaging BPF-integrated packages (e.g. systemd, psc), but I think it's the best we can do right now to not put kernel builds in the dependency chain of those packages.

P.S.: I agree with your analysis of CO-RE above.
