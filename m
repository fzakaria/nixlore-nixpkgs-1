From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init grist core at 1.5.1
Date: Wed, 29 Jan 2025 11:35:28 +0000
Message-ID: <376176.c2621399359@nixpkgs.nixlore.dev>
In-Reply-To: <376176@nixpkgs.nixlore.dev>
References: <376176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376176#issuecomment-2621399359
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sandboxing fail: `Exception: gvisor runsc problem: ["runsc", "-root", "/tmp/runsc", "-rootless", "-debug", "-network", "none", "run", "_tmp_tmpw0588zbf"]`, yes?

I didn't find anything so far, and I'll give this a break for now, but one useful command, that I used to get into the service context, maybe it can be helpful for you as well:

`nsenter -t $(systemctl show grist-core.service --property MainPID --value) -a --wd=/run/grist-core -e -S follow -- /nix/store/<hash>-bash-interactive-5.2p37/bin/bash --norc`
