From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: use Darwin architecture names for `config` and `uname`
Date: Tue, 25 Mar 2025 22:15:10 +0000
Message-ID: <393213.c2752671413@nixpkgs.nixlore.dev>
In-Reply-To: <393213@nixpkgs.nixlore.dev>
References: <393213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393213#issuecomment-2752671413
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn’t rename `aarch64-darwin` and it would be horribly breaking to do so. We only adjust the `config` triple, not the double. I’m bootstrapping it now. I think the main question, assuming bootstrap doesn’t immediately fall over horribly, is whether GCC will be happy with it. It may also be best to wait until after branch‐off for this, but I guess if things seem to build and it unblocks `llvmPackages_20` then we could do it now.
