From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: deprecate latestCompatibleLinuxPackages
Date: Sun, 22 Sep 2024 15:03:55 +0000
Message-ID: <341596.c2366828571@nixpkgs.nixlore.dev>
In-Reply-To: <341596@nixpkgs.nixlore.dev>
References: <341596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341596#issuecomment-2366828571
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Beware that what is extracted there may not get a “vanilla” Kernel (since it’s possible that `pname == "linux"` is insufficient), which was part of the problem. The inescapable problem is that the latest Kernel version can (and almost certainly will) go backwards.

My question for you and others who still want this: since at any time the Kernel version provided can go backwards (usually to the latest LTS Kernel, which is typically the nixpkgs’ default Kernel), that means one should be okay with using the latest LTS Kernel at any time, forgoing newer Kernel version fixes and hardware support. Given that, why not just always use the latest LTS Kernel, since you might be implicitly rolled-back to it at any time anyway?
