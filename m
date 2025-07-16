From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blender: 4.4 -> 4.5
Date: Wed, 16 Jul 2025 09:13:22 +0000
Message-ID: <415996.c3077683219@nixpkgs.nixlore.dev>
In-Reply-To: <415996@nixpkgs.nixlore.dev>
References: <415996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415996#issuecomment-3077683219
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @drupol @amarshall looking at that log, it's simply an issue with a patch that was finally upstreamed, no reason to jump the gun just yet.

Yes I noticed and I haven't tried to fix it once I saw upstream has decided to drop support for this platform.

That said, I still believe we should consider the broader picture. Even if we manage to fix this particular problem and get Blender 4.5 building on `x86_64-darwin` for now, upstream has officially dropped support for that platform. In my view, it is **not** within the scope of Nixpkgs as a package collection and Nix as a package manager to maintain compatibility for platforms that upstream no longer supports.

Doing so risks setting a precedent where we assume long-term maintenance responsibility for unsupported platforms, which may introduce ongoing fragility. It is likely that similar issues will recur in the near future, at which point we will most probably face the same decision again, potentially with more complex breakages.

To remain sustainable, I think it is reasonable to align our support matrix with upstream’s, unless there's a strong and ongoing commitment from contributors to maintain the necessary patches and testing.
