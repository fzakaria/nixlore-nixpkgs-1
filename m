From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.kernels.linux_5_10
Date: Sat, 10 May 2025 06:31:29 +0000
Message-ID: <403985.c2868503162@nixpkgs.nixlore.dev>
In-Reply-To: <403985@nixpkgs.nixlore.dev>
References: <403985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403985#issuecomment-2868503162
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not involved in kernel maintenance in nixos so not in a position to approve anything, but I agree a quick workaround until pahole is fixed is probably better than waiting for anyone using that kernel.

The warning patch is trivial to backport if you also pick 22e8ebe35a2e30ee19e02c41cacc99c2f896bc4b before, but I think disabling overlay for 5.10 x86_64 is simpler so I'd suggest opening a PR with that.


I haven't had time to follow up with pahole folks yet, will report here when I do so we can remove that config wart at this point -- once we have a solution we can backport that patch to pahole early in nixos so it won't necessarily be very long but it's still simpler to just workaround first.
