From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: `"${pkg}/bin/${pkg.meta.mainProgram}"` -> `"${lib.getExe pkg}"`
Date: Sun, 01 Nov 2026 11:31:20 +0000
Message-ID: <318290.c6557353458@nixpkgs.nixlore.dev>
In-Reply-To: <318290@nixpkgs.nixlore.dev>
References: <318290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318290#issuecomment-6557353458
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably the reason why this never got finished is because we're missing some sort of ratchet system: a rule system enforced by CI, that only applies to new or edited files.

Without it, tree-wide changes require to atomically update the whole tree, get approvals, while also continuously fixing merge conflicts. And new instances of the pattern might come back later.
