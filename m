From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "systemd: 256.6 -> 256.7"
Date: Mon, 11 Nov 2024 21:45:09 +0000
Message-ID: <355284.c2469094508@nixpkgs.nixlore.dev>
In-Reply-To: <355284@nixpkgs.nixlore.dev>
References: <355284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355284#issuecomment-2469094508
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think at most we should revert the specific patch that’s at fault. It’s far too close to release to do an entire `systemd` rollback; we actually probably can’t ship a different `systemd` with the final release at all since we’re already far into the last `staging-next` cycle before release (though we might be able to get a patch in within the first few weeks after release). As far as I know the issue has only been observed on platforms with 16K pages, which we don’t really officially support (since none of our shipped kernels do), though if the incorrectness is observable on any 4K platforms then that would certainly make it more serious.
