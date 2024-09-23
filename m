From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: deprecate latestCompatibleLinuxPackages
Date: Mon, 23 Sep 2024 04:10:49 +0000
Message-ID: <341596.c2367200551@nixpkgs.nixlore.dev>
In-Reply-To: <341596@nixpkgs.nixlore.dev>
References: <341596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341596#issuecomment-2367200551
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do wish this PR had at least added the latest compatible Linux *version number* as a passthru attribute. This doesn't have to be a `linuxPackages` that nixpkgs actually packages; it's just useful to expose the kernel version range that ZFS is compatible with. Then, it would be trivial for out-of-tree uses to re-implement this logic (or improve upon it with broader kernel support ranges) without the nasty `tryEval` / `meta.broken` mechanism. Is that something we could do?

EDIT: Oh, I misunderstood why the `tryEval` was necessary; it's there because of the `throw "linux 6.9 was removed....`. Regardless, exposing the kernel upper bound would be good, I think.
