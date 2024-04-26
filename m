From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zephyr-sdk: init at 0.16.5-1
Date: Fri, 26 Apr 2024 19:54:32 +0000
Message-ID: <294092.c2080035780@nixpkgs.nixlore.dev>
In-Reply-To: <294092@nixpkgs.nixlore.dev>
References: <294092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294092#issuecomment-2080035780
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in favor of merging this over #255017, but you should probably add yourself to the maintainers list :)

The libpython 3.8 should also be fixed before merging, but I was unable to do so: since the original PR, `python38` has been removed from nixpkgs, and since python minor versions aren't ABI compatible, we can't do something simple like substituting it for `python39`.
I asked about this on Matrix, but there wasn't really a clear consensus and the best suggestions were to either _drop it_ or _do it out-of-tree_.

I see the only two options here as either trying to upstream a change into zephyr that builds the artifacts with a newer version of python, or doing this out of tree.
