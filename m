From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] actual-server: 25.1.0 -> 25.3.1; adapt to git repo restructuring
Date: Fri, 07 Mar 2025 11:28:07 +0000
Message-ID: <386680.c2706213185@nixpkgs.nixlore.dev>
In-Reply-To: <386680@nixpkgs.nixlore.dev>
References: <386680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386680#issuecomment-2706213185
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh err didn't notice #386354 before making this. Sorry completely my fault. 😅

Between this and #386354, the differences are:
- This PR copies the whole `actualbudget/actual` repo into `$out/lib/actual`, while #386354 copies only `packages/sync-server` subdirectory. IMHO, it's more fool-proof to copy the whole repo, since it's possible that there will be cross-references between packages in the same repo in the future (judging from the plan to [deprecate `@actual-app/web` package on NPM](https://actualbudget.org/blog/release-25.3.0)).
- This PR also contain `NODE_PATH` fix, while #386354 doesn't.
- Slight differences in formatting, and in the order arch-specific hashes are listed (this tripped me off at first, but hashes are actually the same).
