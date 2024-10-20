From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest nixos unstable fails to build udev-rules
Date: Sun, 20 Oct 2024 11:49:35 +0000
Message-ID: <349975.c2424879008@nixpkgs.nixlore.dev>
In-Reply-To: <349975@nixpkgs.nixlore.dev>
References: <349975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349975#issuecomment-2424879008
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I think the issue is caused by this line in your config: https://git.sr.ht/~pimeys/nixos/tree/bff8a0c999e581f6f46ddb78151f2fd4e1a2bd80/item/core/default.nix#L82
When I add that line to my config, I can reproduce the issue.

Is there a specific reason for this line? Nix already provides `/bin/sh` in the sandbox by default.

I'm not entirely sure why it breaks this build though, because when reading the nix docs, I would expect this to actually do the right thing.
