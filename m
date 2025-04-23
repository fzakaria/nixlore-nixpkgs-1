From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: --add-flag and --append-flag arguments
Date: Wed, 23 Apr 2025 22:13:46 +0000
Message-ID: <400649.c2825607356@nixpkgs.nixlore.dev>
In-Reply-To: <400649@nixpkgs.nixlore.dev>
References: <400649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400649#issuecomment-2825607356
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. So, both implementations have the new flag, variables dont expand at runtime in either of them, interspersed with the old --add-flags which works as before. And suggested changes have been implemented :) That is how it should be yes?

Trying to get the flags from the new argument to be separate and still expand at runtime in makeShellWrapper proved difficult, so I figured consistent behavior for the flag between both wrappers made more sense. The old ones in makeShellWrapper still expand as normal obviously.

If you think the variables should expand at runtime in makeShellWrapper like the --add-flags arguments do, let me know and I can attempt to do that, and if I don't succeed, just remove them makeShellWrapper and submit only the changes to makeBinaryWrapper. But I think Im satisfied with the fact that the new flags currently have the same behavior in both wrappers, and users who want runtime expansion can use --add-flags in makeShellWrapper still.
